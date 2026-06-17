import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserDashboard extends StatelessWidget {
  final StudentRecord student;
  final Account account;
  const UserDashboard({super.key, required this.student, required this.account});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 32),
          _buildNPMCard(),
          const SizedBox(height: 32),
          const Text("Status Pendaftaran", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
          _buildRegistrationSteps(),
          const SizedBox(height: 32),
          _buildSummaryStats(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Halo, ${student.name}!",
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        Text(
          "Selamat datang di Portal Admisi Universitas Nusantara Raya.",
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildNPMCard() {
    bool isComplete = student.npm != null;
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("STATUS KEANGGOTAAN", style: TextStyle(color: Colors.blueAccent, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                const SizedBox(height: 12),
                Text(
                  isComplete ? "Selamat! NPM Anda Telah Terbit" : "NPM Belum Terbit",
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  isComplete 
                    ? "Seluruh berkas Anda telah diverifikasi oleh tim BAAK." 
                    : "NPM akan diterbitkan otomatis setelah verifikasi berkas mencapai 100%.",
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
                if (isComplete) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(color: Colors.tealAccent, borderRadius: BorderRadius.circular(12)),
                    child: Text(
                      student.npm!, 
                      style: const TextStyle(color: Color(0xFF0D1B2A), fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1.5)
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 20),
          _buildProgressCircle(student.docsUploaded / 7),
        ],
      ),
    );
  }

  Widget _buildProgressCircle(double pct) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 100,
          height: 100,
          child: CircularProgressIndicator(
            value: pct,
            strokeWidth: 10,
            backgroundColor: Colors.white12,
            color: Colors.tealAccent,
          ),
        ),
        Text("${(pct * 100).toInt()}%", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _buildRegistrationSteps() {
    bool hasTrack = student.track != null;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        children: [
          _buildStepItem("Pilihan Jalur", hasTrack ? student.track!.name.toUpperCase() : "BELUM PILIH", Icons.map, hasTrack),
          _buildStepDivider(),
          _buildStepItem("Verifikasi Berkas", "${student.docsUploaded} / ${student.docsTotal} Berkas", Icons.file_present, student.docsUploaded == student.docsTotal),
          _buildStepDivider(),
          _buildStepItem("Hasil Seleksi", student.selectionStatus.name.toUpperCase(), Icons.emoji_events, student.selectionStatus != SelectionStatus.pending),
        ],
      ),
    );
  }

  Widget _buildStepItem(String label, String val, IconData icon, bool done) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: done ? Colors.teal[50] : Colors.grey[50], borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: done ? Colors.teal : Colors.grey, size: 20),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
            Text(val, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
          ],
        ),
        const Spacer(),
        if (done) const Icon(Icons.check_circle, color: Colors.teal, size: 20) else const Icon(Icons.radio_button_unchecked, color: Colors.grey, size: 20),
      ],
    );
  }

  Widget _buildStepDivider() {
    return Container(
      margin: const EdgeInsets.only(left: 22),
      height: 20,
      width: 2,
      color: Colors.grey[100],
    );
  }

  Widget _buildSummaryStats() {
    return Row(
      children: [
        Expanded(child: _buildInfoBox("Fakultas", student.faculty ?? "Belum Dipilih", Colors.blue)),
        const SizedBox(width: 16),
        Expanded(child: _buildInfoBox("Program Studi", student.program ?? "Belum Dipilih", Colors.purple)),
      ],
    );
  }

  Widget _buildInfoBox(String l, String v, Color c) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(v, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
