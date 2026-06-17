import { XCircle, Clock, CheckCircle2, AlertTriangle } from "lucide-react";
import { DocStatus } from "../types";

export const DOC_TYPES = [
  { id: "ktp", title: "Kartu Tanda Penduduk / KK", category: "Identitas", formats: "PDF, JPG", maxSize: "2MB" },
  { id: "ijazah", title: "Ijazah / SKL Legalisir", category: "Akademik", formats: "PDF", maxSize: "5MB" },
  { id: "transcript", title: "Transkrip Nilai Rapor", category: "Akademik", formats: "PDF", maxSize: "5MB" },
  { id: "photo", title: "Pasfoto Formal (4x6)", category: "Identitas", formats: "JPG, PNG", maxSize: "1MB" },
  { id: "english", title: "Sertifikat TOEFL / IELTS", category: "Pendukung", formats: "PDF", maxSize: "2MB" },
  { id: "financial", title: "Bukti Pembayaran UKT / Registrasi", category: "Persyaratan", formats: "PDF, JPG", maxSize: "5MB" },
  { id: "medical", title: "Surat Keterangan Sehat & Bebas Narkoba", category: "Persyaratan", formats: "PDF", maxSize: "2MB" }
];

export const sdCfg: Record<DocStatus, { label: string; cell: string; text: string; badge: string; icon: any }> = {
  missing: { label: "Belum Upload", cell: "bg-red-50 text-red-600", text: "text-red-600", badge: "border-red-200 bg-red-50 text-red-700", icon: XCircle },
  uploaded: { label: "Telah Diunggah", cell: "bg-blue-50 text-blue-600", text: "text-blue-600", badge: "border-blue-200 bg-blue-50 text-blue-700", icon: Clock },
  reviewing: { label: "Sedang Direview", cell: "bg-amber-50 text-amber-600", text: "text-amber-600", badge: "border-amber-200 bg-amber-50 text-amber-700", icon: Clock },
  verified: { label: "Terverifikasi (Valid)", cell: "bg-teal-50 text-teal-600", text: "text-teal-600", badge: "border-teal-200 bg-teal-50 text-teal-700", icon: CheckCircle2 },
  rejected: { label: "Ditolak (Butuh Re-upload)", cell: "bg-rose-50 text-rose-600", text: "text-rose-600", badge: "border-rose-200 bg-rose-50 text-rose-700", icon: AlertTriangle }
};

export const inputCls = "w-full border border-gray-200 rounded-xl px-3.5 py-2 text-[13px] text-gray-800 placeholder-gray-400 focus:outline-none focus:border-gray-400 bg-white transition-all";

export const avatarColors: Record<string, string> = {
  Engineering: "bg-blue-600", Medicine: "bg-rose-600", Economy: "bg-emerald-600",
  Social: "bg-purple-600", Law: "bg-amber-700", "Computer Science": "bg-cyan-600", Psychology: "bg-pink-600"
};

export const facultyOptions = ["Engineering", "Medicine", "Economy", "Social", "Law", "Computer Science", "Psychology"];

export const majorsByFaculty: Record<string, string[]> = {
  Engineering: ["Teknik Informatika", "Teknik Elektro", "Teknik Sipil", "Teknik Mesin"],
  Medicine: ["Pendidikan Dokter", "Farmasi", "Ilmu Keperawatan", "Kedokteran Gigi"],
  Economy: ["Akuntansi", "Manajemen", "Ekonomi Pembangunan", "Bisnis Digital"],
  Social: ["Ilmu Komunikasi", "Hubungan Internasional", "Sosiologi", "Ilmu Politik"],
  Law: ["Hukum Pidana", "Hukum Perdata", "Hukum Internasional"],
  "Computer Science": ["Sistem Informasi", "Sains Data", "Teknologi Informasi", "Kecerdasan Buatan"],
  Psychology: ["Psikologi Klinis", "Psikologi Industri", "Psikologi Pendidikan"]
};

export const ADMISSION_TRACKS: { id: any; label: string; desc: string }[] = [
  { id: "Mandiri", label: "Jalur Mandiri", desc: "Seleksi berdasarkan ujian tertulis mandiri UNR." },
  { id: "Prestasi", label: "Jalur Prestasi", desc: "Seleksi berdasarkan prestasi akademik atau non-akademik." },
  { id: "Kerjasama", label: "Jalur Kerjasama", desc: "Khusus bagi calon mahasiswa dari institusi mitra." },
  { id: "Internasional", label: "Jalur Internasional", desc: "Untuk calon mahasiswa warga negara asing." }
];
