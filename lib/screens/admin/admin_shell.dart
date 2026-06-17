import 'package:flutter/material.dart';
import '../../models/app_models.dart';
import 'admin_pmb_dashboard.dart';
import 'admin_selection.dart';
import 'admin_ranking.dart';
import 'admin_students.dart';

class AdminShell extends StatefulWidget {
  final Account account;
  final List<StudentRecord> students;
  final VoidCallback onLogout;
  final Function(List<StudentRecord>) onUpdateStudents;

  const AdminShell({
    super.key,
    required this.account,
    required this.students,
    required this.onLogout,
    required this.onUpdateStudents,
  });

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      AdminPMBDashboard(students: widget.students),
      AdminSelection(
        students: widget.students,
        onUpdateScore: (id, scores) {
          final updated = widget.students.map((s) {
            if (s.tempId == id) {
              s.scores.exam = scores['exam']!;
              s.scores.report = scores['report']!;
              s.scores.achievement = scores['achievement']!;
              
              if (s.track == AdmissionTrack.mandiri) {
                // Mandiri: 50% Exam + 50% Report
                s.scores.finalScore = (s.scores.exam * 0.5) + (s.scores.report * 0.5);
              } else if (s.track == AdmissionTrack.prestasi || s.track == AdmissionTrack.kerjasama || s.track == AdmissionTrack.internasional) {
                // Jalur Prestasi/Kerjasama/Internasional: 50% Exam + 30% Report + 20% Achievement
                s.scores.finalScore = (s.scores.exam * 0.5) + (s.scores.report * 0.3) + (s.scores.achievement * 0.2);
              } else if (s.track == AdmissionTrack.pindahan) {
                // Pindahan: 50% Uji Kompetensi (Exam) + 30% IPK Asal (Report) + 20% Achievement
                s.scores.finalScore = (s.scores.exam * 0.5) + (s.scores.report * 0.3) + (s.scores.achievement * 0.2);
              }

              // Otomatisasi Status Kelulusan
              if (s.scores.finalScore >= 75) {
                s.selectionStatus = SelectionStatus.lulus;
              } else {
                s.selectionStatus = SelectionStatus.tidakLulus;
              }
            }
            return s;
          }).toList();
          widget.onUpdateStudents(updated);
        },
        onUpdateSelection: (id, status) {
          final updated = widget.students.map((s) {
            if (s.tempId == id) s.selectionStatus = status;
            return s;
          }).toList();
          widget.onUpdateStudents(updated);
        },
      ),
      AdminRanking(students: widget.students),
      AdminStudents(students: widget.students),
      _buildBAAKLog(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        title: const Text("UNR Admin Portal", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout, size: 20),
            tooltip: "Logout",
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF0D1B2A)),
              accountName: Text(widget.account.name),
              accountEmail: Text(widget.account.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.amber,
                child: Text(widget.account.avatar, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            _buildDrawerItem(0, Icons.dashboard, "PMB Dashboard"),
            _buildDrawerItem(1, Icons.how_to_reg, "Seleksi"),
            _buildDrawerItem(2, Icons.emoji_events, "Ranking"),
            _buildDrawerItem(3, Icons.people, "Daftar Mahasiswa"),
            _buildDrawerItem(4, Icons.history, "Portal Log"),
          ],
        ),
      ),
      body: pages[_selectedIndex],
    );
  }

  Widget _buildBAAKLog() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("BAAK System Logs", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          const Text("Catatan aktivitas sistem dan teknologi pendukung (SMS/OCR).", style: TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 32),
          _buildLogItem("SMS Gateway", "Notifikasi kelulusan terkirim ke 152 pendaftar.", "success", Icons.sms),
          _buildLogItem("OCR Service", "Verifikasi otomatis KTP pendaftar REG-24081 berhasil.", "info", Icons.document_scanner),
          _buildLogItem("Payment Gateway", "Sinkronisasi biaya pendaftaran Semester Ganjil selesai.", "success", Icons.sync),
          _buildLogItem("System Security", "Browser proctoring mendeteksi 2 pelanggaran pada ujian mandiri.", "warning", Icons.security),
        ],
      ),
    );
  }

  Widget _buildLogItem(String title, String msg, String type, IconData icon) {
    Color color = Colors.blue;
    if (type == "success") color = Colors.teal;
    if (type == "warning") color = Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!)),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(msg, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const Text("Just now", style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    return ListTile(
      selected: _selectedIndex == index,
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontSize: 13)),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}
