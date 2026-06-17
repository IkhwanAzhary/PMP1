import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserSelectionResult extends StatelessWidget {
  final StudentRecord student;
  const UserSelectionResult({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    bool isLulus = student.selectionStatus == SelectionStatus.lulus;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isLulus ? Colors.teal : const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(24),
              gradient: isLulus 
                ? const LinearGradient(colors: [Colors.teal, Color(0xFF00796B)]) 
                : const LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF0F172A)]),
            ),
            child: Column(
              children: [
                Icon(isLulus ? Icons.emoji_events : Icons.pending_actions, color: Colors.white, size: 64),
                const SizedBox(height: 16),
                Text(
                  isLulus ? "SELAMAT! ANDA LULUS" : "HASIL SELEKSI: ${student.selectionStatus.name.toUpperCase()}",
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  isLulus 
                    ? "Silakan segera lakukan daftar ulang dan pembayaran UKT." 
                    : "Skor Anda sedang ditinjau atau silakan coba lagi di gelombang berikutnya.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildScoreCard(),
        ],
      ),
    );
  }

  Widget _buildScoreCard() {
    bool isMandiri = student.track == AdmissionTrack.mandiri;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          const Text("Transparansi Penilaian", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              if (isMandiri) ...[
                _buildScoreItem("Ujian", student.scores.exam, 0.5),
                _buildScoreItem("Rapor", student.scores.report, 0.5),
              ] else ...[
                _buildScoreItem("Ujian", student.scores.exam, 0.5),
                _buildScoreItem("Rapor", student.scores.report, 0.3),
                _buildScoreItem("Prestasi", student.scores.achievement, 0.2),
              ],
            ],
          ),
          const Divider(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("FINAL AGGREGATE SCORE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Text(
                student.scores.finalScore.toStringAsFixed(2),
                style: const TextStyle(color: Colors.blue, fontSize: 24, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, double score, double weight) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(score.toStringAsFixed(1), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text("(${(weight * 100).toInt()}%)", style: const TextStyle(fontSize: 9, color: Colors.grey)),
      ],
    );
  }
}

// Helper to fix colors in basic flutter without custom libraries
extension on Color {
  static Color slate(int weight) => const Color(0xFF1E293B);
}
