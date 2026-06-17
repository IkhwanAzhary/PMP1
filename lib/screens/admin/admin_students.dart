import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class AdminStudents extends StatelessWidget {
  final List<StudentRecord> students;
  const AdminStudents({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 32),
          Expanded(child: _buildStudentTable(context)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Manajemen Mahasiswa", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            Text("Daftar seluruh mahasiswa baru dan pengelolaan mahasiswa pindahan.", style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text("Tambah Mahasiswa Pindahan"),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16)),
        )
      ],
    );
  }

  Widget _buildStudentTable(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SingleChildScrollView(
          child: DataTable(
            columns: const [
              DataColumn(label: Text("MAHASISWA")),
              DataColumn(label: Text("PRODI")),
              DataColumn(label: Text("BERKAS")),
              DataColumn(label: Text("AKSI")),
            ],
            rows: students.map((s) => DataRow(cells: [
              DataCell(Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(s.tempId, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              )),
              DataCell(Text(s.program ?? "Belum Pilih", style: TextStyle(fontSize: 11, color: s.program == null ? Colors.red : Colors.black))),
              DataCell(
                s.uploadedFiles.isEmpty 
                ? const Text("Kosong", style: TextStyle(fontSize: 10, color: Colors.grey))
                : Text("${s.uploadedFiles.length} File", style: const TextStyle(fontSize: 11, color: Colors.teal, fontWeight: FontWeight.bold))
              ),
              DataCell(Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.folder_open, size: 18, color: Colors.blue),
                    onPressed: () => _showDocumentsDialog(context, s),
                    tooltip: "Lihat Berkas",
                  ),
                  IconButton(icon: const Icon(Icons.edit, size: 18), onPressed: () {}),
                ],
              )),
            ])).toList(),
          ),
        ),
      ),
    );
  }

  void _showDocumentsDialog(BuildContext context, StudentRecord student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Berkas: ${student.name}"),
        content: SizedBox(
          width: 400,
          child: student.uploadedFiles.isEmpty
              ? const Text("Belum ada berkas yang diunggah.")
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: student.uploadedFiles.length,
                  itemBuilder: (context, index) {
                    final file = student.uploadedFiles[index];
                    return ListTile(
                      leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                      title: Text(file['title'] ?? "Dokumen"),
                      subtitle: Text(file['name'] ?? "", style: const TextStyle(fontSize: 10)),
                      trailing: IconButton(
                        icon: const Icon(Icons.download, color: Colors.teal),
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Berhasil mengunduh ${file['name']} ke perangkat Admin!"))
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup")),
        ],
      ),
    );
  }
}
