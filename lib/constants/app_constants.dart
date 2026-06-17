import 'package:flutter/material.dart';
import '../models/app_models.dart';

class AppConstants {
  static const Color primaryDark = Color(0xFF0D1B2A);
  static const Color accentAmber = Color(0xFFFFC107);
  
  static const List<String> facultyOptions = [
    "Engineering", "Medicine", "Economy", "Social", "Law", "Computer Science", "Psychology"
  ];

  static const Map<String, List<String>> majorsByFaculty = {
    "Engineering": ["Teknik Informatika", "Teknik Elektro", "Teknik Sipil", "Teknik Mesin"],
    "Medicine": ["Pendidikan Dokter", "Farmasi", "Ilmu Keperawatan", "Kedokteran Gigi"],
    "Economy": ["Akuntansi", "Manajemen", "Ekonomi Pembangunan", "Bisnis Digital"],
    "Social": ["Ilmu Komunikasi", "Hubungan Internasional", "Sosiologi", "Ilmu Politik"],
    "Law": ["Hukum Pidana", "Hukum Perdata", "Hukum Internasional"],
    "Computer Science": ["Sistem Informasi", "Sains Data", "Teknologi Informasi", "Kecerdasan Buatan"],
    "Psychology": ["Psikologi Klinis", "Psikologi Industri", "Psikologi Pendidikan"]
  };

  static final List<Map<String, String>> docTypes = [
    { "id": "ktp", "title": "Kartu Tanda Penduduk / KK", "category": "Identitas" },
    { "id": "ijazah", "title": "Ijazah / SKL Legalisir", "category": "Akademik" },
    { "id": "transcript", "title": "Transkrip Nilai Rapor", "category": "Akademik" },
    { "id": "photo", "title": "Pasfoto Formal (4x6)", "category": "Identitas" },
    { "id": "english", "title": "Sertifikat TOEFL / IELTS", "category": "Pendukung" },
    { "id": "financial", "title": "Bukti Pembayaran UKT / Registrasi", "category": "Persyaratan" },
    { "id": "medical", "title": "Surat Keterangan Sehat & Bebas Narkoba", "category": "Persyaratan" }
  ];

  static List<Map<String, String>> getDocTypesForTrack(AdmissionTrack? track) {
    List<Map<String, String>> docs = List.from(docTypes);
    
    // Khusus Jalur Mandiri: Gunakan "Nilai Rapor" (id: transcript)
    if (track == AdmissionTrack.mandiri) {
      int transcriptIndex = docs.indexWhere((d) => d['id'] == 'transcript');
      if (transcriptIndex != -1) {
        docs[transcriptIndex] = { "id": "transcript", "title": "Nilai Rapor", "category": "Akademik" };
      }
    }
    
    // Khusus Jalur Pindahan: Ubah Transkrip Rapor menjadi Sertifikat Prestasi
    if (track == AdmissionTrack.pindahan) {
      int transcriptIndex = docs.indexWhere((d) => d['id'] == 'transcript');
      if (transcriptIndex != -1) {
        docs[transcriptIndex] = { "id": "achievement_doc", "title": "Sertifikat / Piagam Prestasi", "category": "Prestasi" };
      }
    }
    
    if (track == AdmissionTrack.prestasi || track == AdmissionTrack.kerjasama || track == AdmissionTrack.internasional) {
      docs.add({ "id": "achievement_doc", "title": "Sertifikat / Piagam Prestasi", "category": "Prestasi" });
    }
    
    if (track == AdmissionTrack.pindahan) {
      docs.addAll([
        { "id": "transcript_origin", "title": "Transkrip Nilai Kampus Asal", "category": "Pindahan" },
        { "id": "transfer_letter", "title": "Surat Pindah Resmi (PDDIKTI)", "category": "Pindahan" },
        { "id": "accreditation", "title": "Sertifikat Akreditasi Prodi Asal", "category": "Pindahan" },
      ]);
    }
    return docs;
  }

  static String getDocStatusLabel(DocStatus status) {
    switch (status) {
      case DocStatus.missing: return "Belum Upload";
      case DocStatus.uploaded: return "Telah Diunggah";
      case DocStatus.reviewing: return "Sedang Direview";
      case DocStatus.verified: return "Terverifikasi";
      case DocStatus.rejected: return "Ditolak";
    }
  }

  static Color getDocStatusColor(DocStatus status) {
    switch (status) {
      case DocStatus.missing: return Colors.red;
      case DocStatus.uploaded: return Colors.blue;
      case DocStatus.reviewing: return Colors.orange;
      case DocStatus.verified: return Colors.teal;
      case DocStatus.rejected: return Colors.pink;
    }
  }
}
