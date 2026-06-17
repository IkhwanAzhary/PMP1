import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserSelectionTrack extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;

  const UserSelectionTrack({super.key, required this.student, required this.onUpdate});

  @override
  State<UserSelectionTrack> createState() => _UserSelectionTrackState();
}

class _UserSelectionTrackState extends State<UserSelectionTrack> {
  AdmissionTrack? selectedTrack;

  @override
  void initState() {
    super.initState();
    selectedTrack = widget.student.track;
  }

  @override
  Widget build(BuildContext context) {
    bool isLocked = widget.student.trackLocked;
    bool isPaid = widget.student.registrationPaid;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Jalur Seleksi Pendaftaran", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  Text("Pilih jalur yang sesuai dengan kualifikasi Anda.", style: TextStyle(color: Colors.grey)),
                ],
              ),
              if (isLocked)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(12)),
                  child: const Row(
                    children: [
                      Icon(Icons.lock, size: 14, color: Colors.teal),
                      SizedBox(width: 4),
                      Text("TERKUNCI", style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 10)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 32),
          if (!isPaid)
            _buildPaymentLockedState()
          else ...[
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: MediaQuery.of(context).size.width > 800 ? 2 : 1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.5, // Perkecil box dengan mengatur aspect ratio
              children: [
                _buildTrackCard(AdmissionTrack.mandiri, "Jalur Mandiri", "Ujian tulis UNR.", Icons.edit_document, isLocked),
                _buildTrackCard(AdmissionTrack.prestasi, "Jalur Prestasi", "Akademik/Non-Akademik.", Icons.emoji_events, isLocked),
                _buildTrackCard(AdmissionTrack.pindahan, "Jalur Pindahan", "Transfer dari PT lain.", Icons.swap_horiz, isLocked),
                _buildTrackCard(AdmissionTrack.kerjasama, "Jalur Kerjasama", "Khusus instansi mitra.", Icons.handshake, isLocked),
                _buildTrackCard(AdmissionTrack.internasional, "Jalur Internasional", "Warga negara asing.", Icons.public, isLocked),
              ],
            ),
            const SizedBox(height: 32),
            if (!isLocked)
              ElevatedButton(
                onPressed: selectedTrack != null
                    ? () {
                        widget.student.track = selectedTrack;
                        widget.student.trackLocked = true;
                        // Update docsTotal based on track
                        if (selectedTrack == AdmissionTrack.prestasi || selectedTrack == AdmissionTrack.kerjasama || selectedTrack == AdmissionTrack.internasional) {
                          widget.student.docsTotal = 8;
                        } else if (selectedTrack == AdmissionTrack.pindahan) {
                          widget.student.docsTotal = 10;
                        } else {
                          widget.student.docsTotal = 7;
                        }

                        widget.onUpdate(widget.student);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Jalur Seleksi Berhasil Disimpan & Dikunci!"), backgroundColor: Colors.teal),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1B2A),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("SIMPAN JALUR SELEKSI", style: TextStyle(fontWeight: FontWeight.bold)),
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Jalur seleksi Anda telah disimpan dan tidak dapat diubah lagi. Silakan lanjutkan ke tahap berikutnya.",
                        style: TextStyle(fontSize: 12, color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildPaymentLockedState() {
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
            Icon(Icons.payments_outlined, size: 80, color: Colors.amber[300]),
            const SizedBox(height: 24),
            const Text(
              "Akses Terbatas",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Anda wajib melakukan pembayaran biaya pendaftaran terlebih dahulu sebelum dapat memilih Jalur Seleksi.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Silakan buka menu 'Pembayaran' di sidebar.")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("LIHAT MENU PEMBAYARAN", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackCard(AdmissionTrack track, String title, String desc, IconData icon, bool isLocked) {
    bool isSelected = selectedTrack == track;
    return InkWell(
      onTap: isLocked ? null : () => setState(() => selectedTrack = track),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? Colors.blue : Colors.grey[200]!, width: isSelected ? 2 : 1),
          boxShadow: isSelected ? [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10)] : [],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: isSelected ? Colors.blue[50] : Colors.grey[50], borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: isSelected ? Colors.blue : Colors.grey, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(desc, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.blue, size: 20),
          ],
        ),
      ),
    );
  }
}
