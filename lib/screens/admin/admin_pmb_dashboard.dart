import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class AdminPMBDashboard extends StatelessWidget {
  final List<StudentRecord> students;
  const AdminPMBDashboard({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 32),
            _buildStatGrid(context),
            const SizedBox(height: 32),
            // Menggunakan IntrinsicHeight agar Expanded di dalam Row bekerja dengan benar
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 2, child: _buildDistributionCard()),
                  const SizedBox(width: 24),
                  Expanded(flex: 1, child: _buildKPICard()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "PMB Strategic Dashboard",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5),
        ),
        Text(
          "Monitoring real-time capaian target penerimaan mahasiswa baru.",
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildStatGrid(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: constraints.maxWidth > 900 ? 4 : 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.6,
        children: [
          _buildPremiumStatCard("Total Applicants", students.length.toString(), "Calon Mahasiswa", Icons.groups, Colors.blue),
          _buildPremiumStatCard("Target Capacity", "500", "Kuota Tersedia", Icons.track_changes, Colors.purple),
          _buildPremiumStatCard("Passing Grade", "75.0", "Standar Minimal", Icons.verified_user, Colors.amber),
          _buildPremiumStatCard("Revenue Proj.", "1.2B", "Estimasi (Rp)", Icons.payments, Colors.teal),
        ],
      );
    });
  }

  Widget _buildPremiumStatCard(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 20),
              ),
              const Icon(Icons.trending_up, color: Colors.teal, size: 16),
            ],
          ),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          Text(sub, style: TextStyle(fontSize: 9, color: Colors.grey[400])),
        ],
      ),
    );
  }

  Widget _buildDistributionCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.bar_chart, size: 20, color: Colors.blue),
              SizedBox(width: 10),
              Text("Distribusi Jalur Pendaftaran", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 24),
          _buildDistItem("Mandiri", students.where((s) => s.track == AdmissionTrack.mandiri).length, 300, Colors.blue),
          _buildDistItem("Prestasi", students.where((s) => s.track == AdmissionTrack.prestasi).length, 100, Colors.teal),
          _buildDistItem("Kerjasama", students.where((s) => s.track == AdmissionTrack.kerjasama).length, 50, Colors.amber),
          _buildDistItem("Internasional", students.where((s) => s.track == AdmissionTrack.internasional).length, 50, Colors.purple),
        ],
      ),
    );
  }

  Widget _buildDistItem(String label, int count, int max, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text("$count / $max", style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: count / max,
              minHeight: 8,
              backgroundColor: Colors.grey[100],
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKPICard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("KPI Capaian", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildKPIMetric("Verified", 0.68, Colors.tealAccent),
          const SizedBox(height: 20),
          _buildKPIMetric("Yield Rate", 0.85, Colors.amberAccent),
          const SizedBox(height: 40), // Mengganti Spacer dengan fixed height
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
            child: const Text(
              "Estimasi 85% pendaftar akan melakukan daftar ulang.",
              style: TextStyle(color: Colors.white60, fontSize: 10),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildKPIMetric(String label, double val, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
            Text("${(val * 100).toInt()}%", style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(value: val, color: color, backgroundColor: Colors.white12, minHeight: 2),
      ],
    );
  }
}
