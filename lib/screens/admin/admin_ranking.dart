import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class AdminRanking extends StatelessWidget {
  final List<StudentRecord> students;
  const AdminRanking({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    final sorted = [...students]..sort((a, b) => b.scores.finalScore.compareTo(a.scores.finalScore));

    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(sorted),
          const SizedBox(height: 32),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey[100]!),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20)],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SingleChildScrollView(
                  child: DataTable(
                    horizontalMargin: 24,
                    headingRowHeight: 64,
                    dataRowHeight: 72,
                    headingRowColor: MaterialStateProperty.all(const Color(0xFFF8FAFC)),
                    columns: const [
                      DataColumn(label: Text("RANK", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey))),
                      DataColumn(label: Text("PENDAFTAR", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey))),
                      DataColumn(label: Text("JALUR", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey))),
                      DataColumn(label: Text("FINAL SCORE", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey))),
                      DataColumn(label: Text("STATUS", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey))),
                    ],
                    rows: sorted.asMap().entries.map((entry) {
                      int idx = entry.key;
                      final s = entry.value;
                      return _buildDataRow(idx, s);
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(List<StudentRecord> sorted) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ranking & Hasil Akhir", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            Text("Urutan pendaftar berdasarkan perhitungan formula skor akhir (Final Score).", style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
        Row(
          children: [
            _buildQuickStat("Top Score", sorted.isNotEmpty ? sorted[0].scores.finalScore.toStringAsFixed(1) : "0", Colors.blue),
            const SizedBox(width: 16),
            _buildQuickStat("Average", _calcAvg(sorted), Colors.grey[800]!),
          ],
        )
      ],
    );
  }

  String _calcAvg(List<StudentRecord> list) {
    if (list.isEmpty) return "0";
    double sum = list.fold(0, (prev, element) => prev + element.scores.finalScore);
    return (sum / list.length).toStringAsFixed(1);
  }

  Widget _buildQuickStat(String l, String v, Color c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        children: [
          Text(l, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          Text(v, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: c)),
        ],
      ),
    );
  }

  DataRow _buildDataRow(int idx, StudentRecord s) {
    bool isTop3 = idx < 3;
    return DataRow(
      color: isTop3 ? MaterialStateProperty.all(Colors.blue.withOpacity(0.02)) : null,
      cells: [
        DataCell(_buildRankBadge(idx)),
        DataCell(Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isTop3 ? Colors.amber[100] : Colors.grey[100],
              child: Text(s.avatar, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
                Text(s.tempId, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ],
        )),
        DataCell(Text(s.track?.name.toUpperCase() ?? "N/A", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey))),
        DataCell(Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
          child: Text(s.scores.finalScore.toStringAsFixed(2), style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w900, fontSize: 13)),
        )),
        DataCell(_buildStatusChip(s.selectionStatus)),
      ],
    );
  }

  Widget _buildRankBadge(int idx) {
    if (idx == 0) return const Icon(Icons.emoji_events, color: Colors.amber, size: 24);
    if (idx == 1) return const Icon(Icons.emoji_events, color: Colors.grey, size: 24);
    if (idx == 2) return const Icon(Icons.emoji_events, color: Colors.brown, size: 24);
    return Text("#${idx + 1}", style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.grey, fontSize: 13));
  }

  Widget _buildStatusChip(SelectionStatus status) {
    Color color = Colors.grey;
    if (status == SelectionStatus.lulus) color = Colors.teal;
    if (status == SelectionStatus.cadangan) color = Colors.amber;
    if (status == SelectionStatus.tidakLulus) color = Colors.red;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900),
      ),
    );
  }
}
