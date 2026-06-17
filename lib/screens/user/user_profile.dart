import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserProfile extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;

  const UserProfile({super.key, required this.student, required this.onUpdate});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  bool isEditing = false;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController nikController;
  late TextEditingController schoolController;
  late TextEditingController yearController;

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  void _initControllers() {
    nameController = TextEditingController(text: widget.student.name);
    emailController = TextEditingController(text: widget.student.email);
    phoneController = TextEditingController(text: widget.student.phone == "-" ? "" : widget.student.phone);
    nikController = TextEditingController(text: widget.student.nik);
    schoolController = TextEditingController(text: widget.student.schoolName);
    yearController = TextEditingController(text: widget.student.graduationYear);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nikController.dispose();
    schoolController.dispose();
    yearController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      // Simpan semua data ke model StudentRecord
      widget.student.name = nameController.text;
      widget.student.email = emailController.text;
      widget.student.phone = phoneController.text.isEmpty ? "-" : phoneController.text;
      widget.student.nik = nikController.text;
      widget.student.schoolName = schoolController.text;
      widget.student.graduationYear = yearController.text;
      
      widget.student.avatar = nameController.text.isNotEmpty 
          ? nameController.text.substring(0, 1).toUpperCase() 
          : "U";
      
      isEditing = false;
    });
    
    // Kirim update ke MainRouter agar data tersimpan di list pusat
    widget.onUpdate(widget.student);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Profil berhasil disimpan secara permanen!"),
        backgroundColor: Colors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool hasFaculty = widget.student.faculty != null && widget.student.faculty!.isNotEmpty;
    bool isNewUser = widget.student.nik.isEmpty && widget.student.schoolName.isEmpty;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEditing ? "Edit Biodata" : "Profil Mahasiswa",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  const Text(
                    "Informasi lengkap akun dan biodata pendaftaran.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              if (!isEditing)
                ElevatedButton.icon(
                  onPressed: () => setState(() => isEditing = true),
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text("Edit Profil"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D1B2A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 32),
          _buildProfileCard(hasFaculty, isNewUser),
          const SizedBox(height: 24),
          if (isEditing)
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D1B2A),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("SIMPAN PERUBAHAN", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(bool showFaculty, bool isNewUser) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(Icons.person, "Informasi Pribadi"),
          const SizedBox(height: 20),
          _buildField("Nama Lengkap", nameController, isEditing),
          _buildField("Email", emailController, isEditing),
          
          // Hanya tampilkan jika sudah diisi atau sedang mengedit
          if (!isNewUser || isEditing) ...[
            _buildField("Nomor Telepon", phoneController, isEditing),
            _buildField("NIK / No. KTP", nikController, isEditing),
            const Divider(height: 40),
            _buildSectionHeader(Icons.school, "Informasi Akademik"),
            const SizedBox(height: 20),
            _buildField("Asal Sekolah", schoolController, isEditing),
            _buildField("Tahun Lulus", yearController, isEditing),
            if (showFaculty) ...[
              _buildReadOnlyField("Fakultas", widget.student.faculty!),
              _buildReadOnlyField("Program Studi", widget.student.program!),
            ]
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF0D1B2A)),
        const SizedBox(width: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
      ],
    );
  }

  Widget _buildField(String label, TextEditingController controller, bool enabled) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (enabled)
            TextField(
              controller: controller,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            )
          else
            Text(controller.text.isEmpty ? "-" : controller.text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black54)),
        ],
      ),
    );
  }
}
