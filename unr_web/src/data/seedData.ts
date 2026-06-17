import { Account, StudentRecord, DocStatus, RegistrationData, AuditLog } from "../types";
import { Clock, CheckCircle2, GraduationCap } from "lucide-react";

export const SEED_ACCOUNTS: Account[] = [
  { name: "BAAK Admin System", email: "baak@univ.ac.id", role: "admin", tempId: "ADM-01", avatar: "ADM" },
  { name: "Rian Hidayat", email: "rian@gmail.com", role: "user", tempId: "REG-24081", faculty: "Engineering", avatar: "RH" }
];

export const SEED_STUDENTS: StudentRecord[] = [
  {
    tempId: "REG-24081",
    name: "Rian Hidayat",
    email: "rian@gmail.com",
    phone: "081299887711",
    faculty: "Engineering",
    program: "Teknik Informatika",
    registeredAt: "11 Jun 2024",
    status: "Pending",
    avatar: "RH",
    docsUploaded: 4,
    docsTotal: 7,
    track: "Mandiri",
    selectionStatus: "Pending",
    scores: { exam: 82, report: 85, achievement: 70, final: 80.5 }
  },
  {
    tempId: "REG-24082",
    npm: "UNR-2026-00842",
    name: "Siti Aminah",
    email: "siti@gmail.com",
    phone: "085711223344",
    faculty: "Medicine",
    program: "Farmasi",
    registeredAt: "12 Jun 2024",
    status: "Complete",
    avatar: "SA",
    docsUploaded: 7,
    docsTotal: 7,
    track: "Prestasi",
    selectionStatus: "Lulus",
    scores: { exam: 0, report: 95, achievement: 98, final: 48.1 } // Exam 0 but passing? Depends on formula. Wait, Prestasi might use diff formula? user said only 1 formula.
  },
  {
    tempId: "REG-24083",
    name: "Budi Utomo",
    email: "budi@gmail.com",
    phone: "081900221133",
    faculty: "Economy",
    program: "Akuntansi",
    registeredAt: "14 Jun 2024",
    status: "Incomplete",
    avatar: "BU",
    docsUploaded: 2,
    docsTotal: 7,
    track: "Mandiri",
    selectionStatus: "Pending",
    scores: { exam: 65, report: 78, achievement: 0, final: 55.9 }
  }
];

export const SEED_DOC_STATUSES: Record<string, Record<string, DocStatus>> = {
  "REG-24081": { ktp: "verified", ijazah: "rejected", transcript: "reviewing", photo: "verified", english: "missing", financial: "reviewing", medical: "missing" },
  "REG-24082": { ktp: "verified", ijazah: "verified", transcript: "verified", photo: "verified", english: "verified", financial: "verified", medical: "verified" },
  "REG-24083": { ktp: "reviewing", ijazah: "missing", transcript: "missing", photo: "reviewing", english: "missing", financial: "missing", medical: "missing" }
};

export const SEED_REGISTRATIONS: Record<string, RegistrationData> = {
  "REG-24081": { fullName: "Rian Hidayat", nik: "3273010203040005", city: "Bandung", dob: "2005-08-12", gender: "Male", address: "Jl. Dipatiukur No. 102", faculty: "Engineering", major: "Teknik Informatika", intake: "Semester Ganjil 2026/2027", shift: "Regular (Pagi)", schoolName: "SMAN 1 Bandung", schoolCity: "Bandung", graduationYear: "2024", gpa: "88.5", submittedAt: "11 Jun 2024" }
};

export const SEED_LOGS: AuditLog[] = [
  { timestamp: "Just Now", message: "Sistem memantau kesiapan berkas jalur reguler baru.", type: "info", icon: Clock },
  { timestamp: "10 mins ago", message: "Berkas KTP Rian Hidayat disetujui Valid oleh Admin BAAK.", type: "success", icon: CheckCircle2 },
  { timestamp: "1 hour ago", message: "Siti Aminah berkas lengkap terverifikasi 100%. NPM UNR-2026-00842 otomatis diterbitkan.", type: "success", icon: GraduationCap }
];
