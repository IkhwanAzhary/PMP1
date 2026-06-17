import 'package:flutter/material.dart';
import 'dart:math';
import '../../models/app_models.dart';
import '../../constants/app_constants.dart';

class UserHerRegistration extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;
  const UserHerRegistration({super.key, required this.student, required this.onUpdate});

  @override
  State<UserHerRegistration> createState() => _UserHerRegistrationState();
}

class _UserHerRegistrationState extends State<UserHerRegistration> {
  String? selectedFaculty;
  String? selectedProgram;

  @override
  Widget build(BuildContext context) {
    bool hasTrack = widget.student.track != null;
    bool hasFaculty = widget.student.faculty != null && widget.student.faculty!.isNotEmpty;
    
    // Syarat Akses: Dokumen Lengkap (Verified) DAN Dinyatakan Lulus oleh Admin
    bool isDocsComplete = widget.student.docsUploaded >= widget.student.docsTotal;
    bool isPassed = widget.student.selectionStatus == SelectionStatus.lulus;
    bool canAccess = isDocsComplete && isPassed;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Registrasi Ulang & Penempatan", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Pilih fakultas dan program studi untuk pendaftaran Anda.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          if (!hasTrack)
            _buildLockedState("Pilih Jalur Seleksi terlebih dahulu.")
          else if (!canAccess)
            _buildStrictLockState(isDocsComplete, isPassed)
          else if (!hasFaculty)
            _buildSelectionForm()
          else ...[
            _buildHerRegStatus(),
            const SizedBox(height: 24),
            _buildHerRegForm(),
          ],
        ],
      ),
    );
  }

  Widget _buildStrictLockState(bool docsOk, bool passed) {
    return _buildLockedState(
      !docsOk 
        ? "Lengkapi seluruh dokumen (${widget.student.docsTotal} berkas) untuk melanjutkan."
        : "Dokumen Anda lengkap! Silakan tunggu pengumuman hasil seleksi dari Admin.",
      showProgress: !docsOk,
      showStatusInfo: docsOk && !passed,
    );
  }

  Widget _buildLockedState(String reason, {bool showProgress = false, bool showStatusInfo = false}) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey[100]!),
        ),
        child: Column(
          children: [
            Icon(Icons.lock_person, size: 80, color: Colors.amber[300]),
            const SizedBox(height: 24),
            const Text(
              "Halaman Terkunci",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              reason,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            if (showProgress) ...[
              const SizedBox(height: 32),
              LinearProgressIndicator(
                value: widget.student.docsUploaded / widget.student.docsTotal,
                backgroundColor: Colors.grey[100],
                color: Colors.amber,
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
              ),
              const SizedBox(height: 12),
              Text(
                "Progres Verifikasi: ${widget.student.docsUploaded} / ${widget.student.docsTotal} Berkas",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
            if (showStatusInfo) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Status Anda saat ini masih 'Pending'. Menu Her-Registrasi akan terbuka setelah Admin menyatakan Anda 'LULUS'.",
                        style: TextStyle(fontSize: 11, color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Pilih Penempatan Akademik", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: "Pilih Fakultas", border: OutlineInputBorder()),
            value: selectedFaculty,
            items: AppConstants.facultyOptions.map<DropdownMenuItem<String>>((String f) => DropdownMenuItem<String>(value: f, child: Text(f))).toList(),
            onChanged: (val) => setState(() {
              selectedFaculty = val;
              selectedProgram = null;
            }),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: "Pilih Program Studi", border: OutlineInputBorder()),
            value: selectedProgram,
            items: (selectedFaculty != null ? AppConstants.majorsByFaculty[selectedFaculty]! : <String>[])
                .map<DropdownMenuItem<String>>((String m) => DropdownMenuItem<String>(value: m, child: Text(m))).toList(),
            onChanged: (val) => setState(() => selectedProgram = val),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: (selectedFaculty != null && selectedProgram != null)
              ? () {
                  widget.student.faculty = selectedFaculty;
                  widget.student.program = selectedProgram;
                  // Terbitkan NPM otomatis saat konfirmasi penempatan
                  widget.student.npm = "UNR-${DateTime.now().year}-${Random().nextInt(9999).toString().padLeft(5, '0')}";
                  
                  widget.onUpdate(widget.student);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Fakultas & Prodi Berhasil Dipilih! NPM Anda telah diterbitkan."),
                      backgroundColor: Colors.teal,
                    )
                  );
                }
              : null,
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D1B2A), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
            child: const Text("KONFIRMASI PENEMPATAN"),
          ),
        ],
      ),
    );
  }

  Widget _buildHerRegStatus() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.teal[100]!)),
      child: const Row(
        children: [
          Icon(Icons.check_circle, color: Colors.teal),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Status Akademik: AKTIF", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                Text("Anda terdaftar pada Semester Ganjil 2024/2025.", style: TextStyle(fontSize: 12, color: Colors.teal)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHerRegForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Konfirmasi Her-Registrasi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          _buildInfoField("Tahun Akademik", "2024/2025"),
          _buildInfoField("Semester", "1 (Satu)"),
          _buildInfoField("Status Pembayaran UKT", "Sudah Bayar"),
          const SizedBox(height: 24),
          const Text("Pembaruan Data Kontak", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(labelText: "Alamat Domisili Baru", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D1B2A), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
            child: const Text("KONFIRMASI AKTIF KULIAH"),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoField(String l, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(v, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}
