import 'package:flutter/material.dart';
import '../../models/app_models.dart';
import 'user_dashboard.dart';
import 'user_selection_result.dart';
import 'user_selection_track.dart';
import 'user_documents.dart';
import 'user_payment.dart';
import 'user_exam.dart';
import 'user_her_registration.dart';
import 'user_transfer.dart';
import 'user_profile.dart';

class UserShell extends StatefulWidget {
  final Account account;
  final StudentRecord student;
  final VoidCallback onLogout;
  final Function(StudentRecord) onUpdateStudent;

  const UserShell({
    super.key,
    required this.account,
    required this.student,
    required this.onLogout,
    required this.onUpdateStudent,
  });

  @override
  State<UserShell> createState() => _UserShellState();
}

class _UserShellState extends State<UserShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        title: const Text("UNR Student Portal", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          _buildNotificationIcon(),
          IconButton(onPressed: widget.onLogout, icon: const Icon(Icons.logout, size: 20)),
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
                backgroundColor: Colors.blue,
                child: Text(widget.account.avatar, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            _buildDrawerItem(0, Icons.dashboard, "Dashboard"),
            _buildDrawerItem(1, Icons.person, "Profil"),
            _buildDrawerItem(2, Icons.map, "Jalur Seleksi"),
            _buildDrawerItem(3, Icons.laptop, "Ujian Online"),
            _buildDrawerItem(4, Icons.payments, "Pembayaran"),
            _buildDrawerItem(5, Icons.file_present, "Dokumen Saya"),
            _buildDrawerItem(6, Icons.emoji_events, "Hasil Seleksi"),
            const Divider(),
            _buildDrawerItem(7, Icons.autorenew, "Her-Registrasi"),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          UserDashboard(student: widget.student, account: widget.account),
          UserProfile(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserSelectionTrack(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserExam(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserPayment(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserDocuments(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserSelectionResult(student: widget.student),
          UserHerRegistration(
            student: widget.student,
            onUpdate: widget.onUpdateStudent,
          ),
          UserTransfer(student: widget.student),
        ],
      ),
    );
  }

  Widget _buildNotificationIcon() {
    bool hasUpdate = widget.student.selectionStatus != SelectionStatus.pending;
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.notifications, color: Colors.white, size: 22),
          onPressed: () {
            _showNotificationDialog(widget.student.selectionStatus);
          },
        ),
        if (hasUpdate)
          Positioned(
            right: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
              constraints: const BoxConstraints(minWidth: 8, minHeight: 8),
            ),
          )
      ],
    );
  }

  void _showNotificationDialog(SelectionStatus status) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Notifikasi"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (status == SelectionStatus.lulus)
              const ListTile(
                leading: Icon(Icons.check_circle, color: Colors.teal),
                title: Text("Selamat! Anda Lulus Seleksi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text("Silakan lakukan Registrasi Ulang (Her-Registrasi) segera.", style: TextStyle(fontSize: 11)),
              )
            else if (status == SelectionStatus.tidakLulus)
              const ListTile(
                leading: Icon(Icons.cancel, color: Colors.red),
                title: Text("Mohon Maaf", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text("Anda belum berhasil lulus seleksi kali ini. Tetap semangat!", style: TextStyle(fontSize: 11)),
              )
            else
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Belum ada notifikasi baru.", style: TextStyle(color: Colors.grey, fontSize: 13)),
              ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup")),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    return ListTile(
      selected: _selectedIndex == index,
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}
