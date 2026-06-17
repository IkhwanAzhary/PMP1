import { LucideIcon } from "lucide-react";

export type DocStatus = "missing" | "uploaded" | "reviewing" | "verified" | "rejected";
export type StudentStatus = "Incomplete" | "Pending" | "Complete" | "Rejected";
export type AdmissionTrack = "Mandiri" | "Prestasi" | "Kerjasama" | "Internasional";
export type SelectionStatus = "Lulus" | "Cadangan" | "Tidak Lulus" | "Pending";

export interface StudentScores {
  exam: number;
  report: number;
  achievement: number;
  final: number;
}

export interface Account {
  name: string;
  email: string;
  role: "admin" | "user";
  tempId: string;
  npm?: string;
  faculty?: string;
  avatar: string;
}

export interface StudentRecord {
  tempId: string;
  npm?: string;
  name: string;
  email: string;
  phone: string;
  faculty: string;
  program: string;
  registeredAt: string;
  status: StudentStatus;
  avatar: string;
  docsUploaded: number;
  docsTotal: number;
  // PMB Features
  track: AdmissionTrack;
  selectionStatus: SelectionStatus;
  scores: StudentScores;
  ranking?: number;
}

export interface RegistrationData {
  fullName: string;
  nik: string;
  city: string;
  dob: string;
  gender: string;
  address: string;
  phone?: string;
  faculty: string;
  major: string;
  intake: string;
  shift: string;
  schoolName: string;
  schoolCity: string;
  graduationYear: string;
  gpa: string;
  submittedAt?: string;
}

export interface AuditLog {
  timestamp: string;
  message: string;
  type: "success" | "info" | "warning" | "danger";
  icon: LucideIcon;
}

export interface FileData {
  name: string;
  url: string;
  type: string;
}

export interface PMBStats {
  totalApplicants: number;
  capacity: number;
  passingGrade: number;
  revenueProjection: number;
}
