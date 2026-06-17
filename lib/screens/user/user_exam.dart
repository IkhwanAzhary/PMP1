import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserExam extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;
  const UserExam({super.key, required this.student, required this.onUpdate});

  @override
  State<UserExam> createState() => _UserExamState();
}

class _UserExamState extends State<UserExam> {
  bool isExamStarted = false;
  int currentQuestionIndex = 0;
  int score = 0;
  bool isExamFinished = false;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Apa ibukota Indonesia?",
      "options": ["Bandung", "Jakarta", "Surabaya", "Medan"],
      "answer": 1,
    },
    {
      "question": "Berapakah hasil dari 25 x 4?",
      "options": ["75", "100", "125", "150"],
      "answer": 1,
    },
    {
      "question": "Planet manakah yang dijuluki Planet Merah?",
      "options": ["Venus", "Mars", "Jupiter", "Saturnus"],
      "answer": 1,
    },
    {
      "question": "Siapakah pencipta lagu Indonesia Raya?",
      "options": ["WR Supratman", "Ismail Marzuki", "C. Simanjuntak", "Ibu Sud"],
      "answer": 0,
    },
    {
      "question": "Tahun berapakah Indonesia merdeka?",
      "options": ["1942", "1944", "1945", "1950"],
      "answer": 2,
    },
  ];

  void _startExam() {
    setState(() {
      isExamStarted = true;
      currentQuestionIndex = 0;
      score = 0;
      isExamFinished = false;
    });
  }

  void _answerQuestion(int selectedIndex) {
    if (selectedIndex == questions[currentQuestionIndex]['answer']) {
      score += 20; // 5 questions, total 100
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      setState(() {
        isExamFinished = true;
        isExamStarted = false;
        
        // Update student score
        widget.student.scores.exam = score.toDouble();
        // Recalculate final score: (exam * 0.5) + (report * 0.3) + (achievement * 0.2)
        widget.student.scores.finalScore = (widget.student.scores.exam * 0.5) + 
                                           (widget.student.scores.report * 0.3) + 
                                           (widget.student.scores.achievement * 0.2);
        widget.onUpdate(widget.student);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool hasTrack = widget.student.track != null;
    bool isDocsComplete = widget.student.docsUploaded >= widget.student.docsTotal;
    
    // Semua jalur (Mandiri & Prestasi) sekarang wajib mengikuti ujian online
    // Namun hanya bisa diakses jika seluruh dokumen sudah terverifikasi

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Ujian Masuk & Seleksi", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Pantau jadwal dan ikuti ujian masuk online di sini.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          if (!hasTrack)
            _buildInfoCard(
              "Jalur Belum Dipilih",
              "Silakan pilih jalur pendaftaran terlebih dahulu di menu Jalur Seleksi.",
              Icons.warning_amber_rounded,
              Colors.orange,
            )
          else if (!isDocsComplete)
            _buildInfoCard(
              "Dokumen Belum Lengkap",
              "Sesuai alur pendaftaran, Anda wajib melengkapi dan memverifikasi seluruh dokumen (${widget.student.docsUploaded}/${widget.student.docsTotal}) sebelum dapat mengikuti ujian masuk.",
              Icons.lock_clock,
              Colors.amber,
            )
          else if (isExamFinished)
            _buildExamResult()
          else if (isExamStarted)
            _buildExamQuiz()
          else ...[
            _buildScheduleCard(),
            const SizedBox(height: 24),
            _buildExamPortalCard(),
          ],
        ],
      ),
    );
  }

  Widget _buildExamQuiz() {
    final q = questions[currentQuestionIndex];
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Pertanyaan ${currentQuestionIndex + 1} dari ${questions.length}", style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(q['question'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          ...List.generate(q['options'].length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _answerQuestion(index),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.grey[50],
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey[200]!)),
                  ),
                  child: Text(q['options'][index]),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildExamResult() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.teal[100]!)),
      child: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.teal, size: 64),
          const SizedBox(height: 16),
          const Text("Ujian Selesai!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal)),
          const SizedBox(height: 8),
          Text("Skor Ujian Anda adalah:", style: TextStyle(color: Colors.teal[700])),
          Text("$score / 100", style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.teal)),
          const SizedBox(height: 24),
          const Text(
            "Nilai Anda telah otomatis tersimpan ke dalam sistem seleksi.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => setState(() => isExamFinished = false),
            child: const Text("Kembali ke Jadwal"),
          )
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String desc, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.1))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
                const SizedBox(height: 8),
                Text(desc, style: TextStyle(fontSize: 13, color: Colors.grey[700])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Jadwal Ujian Masuk", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          _buildScheduleItem("Tanggal", "25 Juni 2024", Icons.calendar_today),
          const SizedBox(height: 12),
          _buildScheduleItem("Waktu", "09:00 - 11:00 WIB", Icons.access_time),
          const SizedBox(height: 12),
          _buildScheduleItem("Lokasi", "Online (Browser-based Exam)", Icons.laptop),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String l, String v, IconData i) {
    return Row(
      children: [
        Icon(i, size: 16, color: Colors.grey),
        const SizedBox(width: 12),
        Text(l, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        const Spacer(),
        Text(v, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildExamPortalCard() {
    bool alreadyTaken = widget.student.scores.exam > 0;
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: alreadyTaken ? [Colors.grey, Colors.grey[700]!] : [const Color(0xFF0D1B2A), const Color(0xFF1B263B)]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Icon(Icons.security, color: Colors.tealAccent, size: 48),
          const SizedBox(height: 16),
          Text(alreadyTaken ? "Ujian Telah Diikuti" : "Browser Proctoring Active", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          Text(
            alreadyTaken 
              ? "Anda sudah mengerjakan ujian ini. Skor: ${widget.student.scores.exam}"
              : "Ujian akan diawasi secara otomatis melalui kamera dan deteksi tab browser.",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: alreadyTaken ? null : _startExam,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent, foregroundColor: Colors.black, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text(alreadyTaken ? "SUDAH MENGERJAKAN" : "MULAI UJIAN SEKARANG", style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
