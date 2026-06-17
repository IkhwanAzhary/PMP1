import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../../models/app_models.dart';
import '../../constants/app_constants.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:math';

class UserDocuments extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;
  const UserDocuments({super.key, required this.student, required this.onUpdate});

  @override
  State<UserDocuments> createState() => _UserDocumentsState();
}

class _UserDocumentsState extends State<UserDocuments> {
  // Map untuk melacak dokumen yang sedang dalam proses "pengiriman & verifikasi"
  final Map<String, String> _loadingStatus = {};

  Future<void> _pickUploadAndVerify(String docId, String title) async {
    try {
      // 1. Pilih File Secara Nyata dari Device
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'png', 'jpeg'],
      );

      if (result == null || result.files.isEmpty) return;

      String fileName = result.files.single.name;
      
      setState(() {
        _loadingStatus[docId] = "Mengirim...";
      });

      // Simulasi Pengiriman ke Server
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      
      setState(() {
        _loadingStatus[docId] = "Memverifikasi...";
      });

      // Simulasi Proses AI Verification (OCR & Clarity Check)
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;

      bool isValid;
      if (fileName.toUpperCase().contains("BURAM")) {
        isValid = false;
      } else if (fileName.toUpperCase().contains("JELAS")) {
        isValid = true;
      } else {
        isValid = Random().nextDouble() > 0.15;
      }
      
      setState(() {
        final existingIndex = widget.student.uploadedFiles.indexWhere((f) => f['id'] == docId);
        
        final docData = {
          "id": docId,
          "name": fileName,
          "path": kIsWeb ? "" : (result.files.single.path ?? fileName),
          "title": title,
          "uploadDate": DateTime.now().toString().substring(0, 16),
          "status": isValid ? DocStatus.verified : DocStatus.rejected,
          "message": isValid ? "Dokumen Terverifikasi Otomatis" : "File Terdeteksi Buram / Tidak Terbaca",
        };

        if (existingIndex != -1) {
          if (widget.student.uploadedFiles[existingIndex]['status'] == DocStatus.verified && !isValid) {
            widget.student.docsUploaded--;
          } else if (widget.student.uploadedFiles[existingIndex]['status'] != DocStatus.verified && isValid) {
            widget.student.docsUploaded++;
          }
          widget.student.uploadedFiles[existingIndex] = docData;
        } else {
          widget.student.uploadedFiles.add(docData);
          if (isValid) widget.student.docsUploaded++;
        }

        // AUTO-FILL ACHIEVEMENT SCORE: Jika dokumen prestasi berhasil diverifikasi
        if (docId == "achievement_doc" && isValid) {
          widget.student.scores.achievement = 100.0;
        }

        // AUTO-FILL REPORT SCORE: Jika transkrip nilai diupload
        if (docId == "transcript" && isValid) {
          if (fileName.toUpperCase().contains("100")) {
            widget.student.scores.report = 100.0;
          } else if (fileName.toUpperCase().contains("50")) {
            widget.student.scores.report = 50.0;
          }
        }

        // Hitung ulang Final Score
        if (widget.student.track == AdmissionTrack.mandiri) {
          widget.student.scores.finalScore = (widget.student.scores.exam * 0.5) + (widget.student.scores.report * 0.5);
        } else if (widget.student.track == AdmissionTrack.prestasi) {
          widget.student.scores.finalScore = (widget.student.scores.exam * 0.5) + 
                                             (widget.student.scores.report * 0.3) + 
                                             (widget.student.scores.achievement * 0.2);
        }
      });

      widget.onUpdate(widget.student);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(isValid ? Icons.verified : Icons.error, color: Colors.white),
              const SizedBox(width: 12),
              Text(isValid ? "Sistem: $fileName Valid!" : "Sistem: $fileName Buram!"),
            ],
          ),
          backgroundColor: isValid ? Colors.teal : Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Terjadi kesalahan: $e"), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _loadingStatus.remove(docId);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool hasTrack = widget.student.track != null;
    final docTypes = AppConstants.getDocTypesForTrack(widget.student.track);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Dokumen Pendaftaran", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Gunakan tombol 'Pilih Berkas' untuk mengunggah dokumen dari perangkat Anda.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          
          if (!hasTrack)
            _buildLockedState()
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: docTypes.length,
              separatorBuilder: (c, i) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final doc = docTypes[index];
                final uploadedFile = widget.student.uploadedFiles.firstWhere(
                  (f) => f['id'] == doc['id'], 
                  orElse: () => {},
                );
                
                String? loadingText = _loadingStatus[doc['id']];
                bool isUploaded = uploadedFile.isNotEmpty;
                DocStatus status = isUploaded ? uploadedFile['status'] : DocStatus.missing;
                bool isRejected = status == DocStatus.rejected;
                
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: loadingText != null ? Colors.blue[200]! : (isRejected ? Colors.red[200]! : (status == DocStatus.verified ? Colors.teal[100]! : Colors.grey[100]!)),
                      width: 1.5
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: loadingText != null ? Colors.blue[50] : (isRejected ? Colors.red[50] : (status == DocStatus.verified ? Colors.teal[50] : Colors.grey[50])),
                          borderRadius: BorderRadius.circular(12)
                        ),
                        child: loadingText != null 
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : Icon(
                              isRejected ? Icons.error_outline : (status == DocStatus.verified ? Icons.verified : Icons.file_upload_outlined),
                              color: isRejected ? Colors.red : (status == DocStatus.verified ? Colors.teal : Colors.blue), 
                              size: 20
                            ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doc['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            if (loadingText != null)
                              Text(loadingText, style: const TextStyle(fontSize: 10, color: Colors.blue, fontWeight: FontWeight.bold))
                            else if (isUploaded)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(uploadedFile['name']!, style: TextStyle(fontSize: 10, color: isRejected ? Colors.red : Colors.teal, fontWeight: FontWeight.bold)),
                                  Text(isRejected ? "Gagal: ${uploadedFile['message']}" : "Terverifikasi Sistem", style: TextStyle(fontSize: 9, color: isRejected ? Colors.red : Colors.grey)),
                                ],
                              )
                            else
                              Text(doc['category']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                          ],
                        ),
                      ),
                      if (loadingText == null)
                        ElevatedButton(
                          onPressed: () => _pickUploadAndVerify(doc['id']!, doc['title']!),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isRejected ? Colors.red : (status == DocStatus.verified ? Colors.white : Colors.black), 
                            foregroundColor: status == DocStatus.verified ? Colors.teal : Colors.white,
                            minimumSize: const Size(100, 36), 
                            elevation: 0,
                            side: status == DocStatus.verified ? const BorderSide(color: Colors.teal) : BorderSide.none,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
                          ),
                          child: Text(isRejected ? "Re-upload" : (status == DocStatus.verified ? "Ganti" : "Pilih Berkas"), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildLockedState() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey[100]!)),
        child: Column(
          children: [
            Icon(Icons.lock_person, size: 80, color: Colors.amber[300]),
            const SizedBox(height: 24),
            const Text("Halaman Terkunci", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text("Silakan pilih Jalur Seleksi terlebih dahulu.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
