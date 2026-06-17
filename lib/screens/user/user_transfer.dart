import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserTransfer extends StatelessWidget {
  final StudentRecord student;
  const UserTransfer({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Mahasiswa Pindahan & Transfer Kredit", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Layanan khusus bagi pendaftar dari perguruan tinggi lain.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          _buildTransferInfo(),
          const SizedBox(height: 24),
          _buildTransferForm(),
        ],
      ),
    );
  }

  Widget _buildTransferInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.amber[50], borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.amber[200]!)),
      child: const Row(
        children: [
          Icon(Icons.warning_amber, color: Colors.amber),
          SizedBox(width: 16),
          Expanded(child: Text("Pastikan dokumen transkrip nilai asli dari kampus asal sudah diunggah di menu Dokumen.", style: TextStyle(fontSize: 12, color: Colors.brown))),
        ],
      ),
    );
  }

  Widget _buildTransferForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Data Perguruan Tinggi Asal", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          const TextField(decoration: InputDecoration(labelText: "Nama Universitas Asal", border: OutlineInputBorder())),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(labelText: "Program Studi Asal", border: OutlineInputBorder())),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(labelText: "IPK Terakhir", border: OutlineInputBorder())),
          const SizedBox(height: 24),
          const Text("Daftar Mata Kuliah untuk Transfer Kredit", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 12),
          _buildCreditItem("Kalkulus I", "3 SKS", "A"),
          _buildCreditItem("Pemrograman Dasar", "4 SKS", "A"),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[900], foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
            child: const Text("AJUKAN TRANSFER KREDIT"),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditItem(String name, String sks, String grade) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          const Icon(Icons.check_box, color: Colors.teal, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: const TextStyle(fontSize: 13))),
          Text("$sks · Grade: $grade", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}
