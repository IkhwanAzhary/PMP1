import React, { useState } from "react";
import {
  Account, StudentRecord, DocStatus, RegistrationData,
  AuditLog, FileData, AdmissionTrack, SelectionStatus, StudentStatus
} from "./types";
import {
  SEED_ACCOUNTS, SEED_STUDENTS, SEED_DOC_STATUSES,
  SEED_REGISTRATIONS, SEED_LOGS
} from "./data/seedData";
import { Clock } from "lucide-react";

// Layout Components
import { TopBar } from "./components/layout/TopBar";
import { AdminSidebar } from "./components/layout/AdminSidebar";
import { UserSidebar } from "./components/layout/UserSidebar";

// Pages
import { AuthPage } from "./pages/auth/AuthPage";
import { AdminOverview } from "./pages/admin/AdminOverview";
import { AdminPMBDashboard } from "./pages/admin/AdminPMBDashboard";
import { AdminStudents } from "./pages/admin/AdminStudents";
import { AdminDocuments } from "./pages/admin/AdminDocuments";
import { AdminSelection } from "./pages/admin/AdminSelection";
import { AdminRanking } from "./pages/admin/AdminRanking";
import { BAAKPortalLog } from "./pages/admin/BAAKPortalLog";

import { UserDashboard } from "./pages/user/UserDashboard";
import { UserProfilePage } from "./pages/user/UserProfilePage";
import { UserSelectionTrack } from "./pages/user/UserSelectionTrack";
import { UserDocuments } from "./pages/user/UserDocuments";
import { UserVerification } from "./pages/user/UserVerification";
import { UserSelectionResult } from "./pages/user/UserSelectionResult";
import { PaymentPage } from "./pages/payment/PaymentPage";

export default function App() {
  const [accounts, setAccounts] = useState<Account[]>(SEED_ACCOUNTS);
  const [currentAccount, setCurrent] = useState<Account | null>(null);

  const [students, setStudents] = useState<StudentRecord[]>(SEED_STUDENTS);
  const [docStatuses, setDocStatuses] = useState<Record<string, Record<string, DocStatus>>>(SEED_DOC_STATUSES);
  const [registrations, setRegistrations] = useState<Record<string, RegistrationData>>(SEED_REGISTRATIONS);
  const [logs, setLogs] = useState<AuditLog[]>(SEED_LOGS);
  const [fileStore, setFileStore] = useState<Record<string, Record<string, FileData>>>({});

  const [adminPage, setAdminPage] = useState("Overview");
  const [userPage, setUserPage] = useState("Dashboard");
  const [sidebarOpen, setSidebarOpen] = useState(false);

  const triggerLog = (message: string, type: "success" | "warning" | "info" | "danger") => {
    const newLog: AuditLog = {
      timestamp: new Date().toLocaleTimeString("id-ID", { hour: "2-digit", minute: "2-digit" }),
      message,
      type,
      icon: Clock
    };
    setLogs((prev) => [newLog, ...prev]);
  };

  // PMB Logic: Score Calculation
  const calculateFinalScore = (s: { exam: number, report: number, achievement: number }) => {
    return (s.exam * 0.5) + (s.report * 0.3) + (s.achievement * 0.2);
  };

  const handleUpdateScore = (sid: string, newScores: { exam: number, report: number, achievement: number }) => {
    setStudents(prev => prev.map(st => {
      if (st.tempId !== sid) return st;
      const final = calculateFinalScore(newScores);
      return { ...st, scores: { ...newScores, final } };
    }));
    triggerLog(`Admin memperbarui skor penilaian untuk pendaftar ${sid}.`, "info");
  };

  const handleUpdateSelection = (sid: string, status: SelectionStatus) => {
    setStudents(prev => prev.map(st => st.tempId === sid ? { ...st, selectionStatus: status } : st));
    triggerLog(`Status seleksi pendaftar ${sid} diubah menjadi: ${status.toUpperCase()}.`, status === "Lulus" ? "success" : "warning");
  };

  const handleUpdateTrack = (sid: string, track: AdmissionTrack) => {
    setStudents(prev => prev.map(st => st.tempId === sid ? { ...st, track } : st));
    triggerLog(`User mengubah jalur seleksi menjadi: ${track}.`, "info");
  };

  const handleVerifyDocument = (sid: string, did: string, status: DocStatus) => {
    setDocStatuses((prev) => {
      const updatedUserDocs = { ...prev[sid], [did]: status };
      const verifiedCount = Object.values(updatedUserDocs).filter(v => v === "verified").length;
      const uploadedCount = Object.values(updatedUserDocs).filter(v => v === "uploaded" || v === "reviewing" || v === "verified").length;

      const isComplete = verifiedCount === 7;
      const computedStatus: StudentStatus = isComplete ? "Complete" : "Pending";

      const facCodeMap: Record<string, string> = {
        Engineering: "TK", Medicine: "KD", Economy: "EK",
        Social: "IS", Law: "HK", "Computer Science": "TI", Psychology: "PS"
      };

      let generatedNpm: string | undefined;
      if (isComplete) {
        const stData = students.find(s => s.tempId === sid);
        const regData = registrations[sid];
        const year = new Date().getFullYear();
        const facCode = facCodeMap[stData?.faculty ?? regData?.faculty ?? ""] ?? "XX";
        generatedNpm = `${year}.REG.${facCode}.${String(Math.floor(100 + Math.random() * 899))}`;
      }

      setStudents((prevStuds) => prevStuds.map((st) => {
        if (st.tempId !== sid) return st;
        return {
          ...st,
          docsUploaded: uploadedCount,
          status: computedStatus,
          npm: st.npm || generatedNpm
        };
      }));

      if (currentAccount && currentAccount.tempId === sid && isComplete && !currentAccount.npm) {
        setCurrent(prevAcc => prevAcc ? { ...prevAcc, npm: generatedNpm } : null);
      }

      return { ...prev, [sid]: updatedUserDocs };
    });
  };

  const handleUserUpload = (did: string, status: DocStatus, fileData: FileData) => {
    if (!currentAccount) return;
    const sid = currentAccount.tempId;
    setDocStatuses((prev) => {
      const updatedUserDocs = { ...prev[sid], [did]: status };
      const uploadedCount = Object.values(updatedUserDocs).filter(v => v === "uploaded" || v === "reviewing" || v === "verified").length;
      setStudents((prevStuds) => prevStuds.map((st) => st.tempId === sid ? { ...st, docsUploaded: uploadedCount, status: "Pending" } : st));
      return { ...prev, [sid]: updatedUserDocs };
    });
    triggerLog(`User mengunggah berkas: ${did.toUpperCase()}.`, "info");
  };

  const handleRegister = (acc: Account & { track: AdmissionTrack }) => {
    setAccounts((p) => [...p, acc]);
    const initDocs: Record<string, DocStatus> = { ktp: "missing", ijazah: "missing", transcript: "missing", photo: "missing", english: "missing", financial: "missing", medical: "missing" };
    setDocStatuses((p) => ({ ...p, [acc.tempId]: initDocs }));

    const newStudent: StudentRecord = {
      tempId: acc.tempId,
      name: acc.name,
      email: acc.email,
      phone: "0812XXXXXXXX",
      faculty: acc.faculty ?? "Engineering",
      program: "Belum Mengisi Profil",
      registeredAt: new Date().toLocaleDateString("id-ID", { day: "2-digit", month: "short", year: "numeric" }),
      status: "Incomplete",
      avatar: acc.avatar,
      docsUploaded: 0,
      docsTotal: 7,
      track: acc.track,
      selectionStatus: "Pending",
      scores: { exam: 0, report: 0, achievement: 0, final: 0 }
    };
    setStudents((p) => [newStudent, ...p]);
    setCurrent(acc);
    triggerLog(`Calon Mahasiswa baru terdaftar: ${acc.name}.`, "info");
  };

  if (!currentAccount) return <AuthPage accounts={accounts} onLogin={(a) => setCurrent(a)} onRegister={handleRegister} />;

  const myStudent = students.find(s => s.tempId === currentAccount.tempId)!;
  const myDocs = docStatuses[currentAccount.tempId] ?? {};
  const myRegistration = registrations[currentAccount.tempId];

  const toggleSidebar = () => setSidebarOpen(!sidebarOpen);

  return (
    <div className="min-h-screen bg-slate-50 flex flex-col" style={{ fontFamily: "'Inter', sans-serif" }}>
      <TopBar account={currentAccount} onLogout={() => setCurrent(null)} onToggleSidebar={toggleSidebar} />
      <div className="flex flex-1 overflow-hidden">
        {currentAccount.role === "admin" ? (
          <>
            <AdminSidebar active={adminPage} setActive={setAdminPage} isOpen={sidebarOpen} onClose={() => setSidebarOpen(false)} />
            {adminPage === "Overview" && <AdminOverview students={students} />}
            {adminPage === "Dashboard PMB" && <AdminPMBDashboard students={students} />}
            {adminPage === "Students List" && <AdminStudents students={students} />}
            {adminPage === "Documents Verification" && (
              <AdminDocuments
                students={students}
                docStatuses={docStatuses}
                onVerifyDoc={handleVerifyDocument}
                triggerLog={triggerLog}
                fileStore={fileStore}
              />
            )}
            {adminPage === "Seleksi" && (
              <AdminSelection
                students={students}
                onUpdateScore={handleUpdateScore}
                onUpdateSelection={handleUpdateSelection}
              />
            )}
            {adminPage === "Ranking" && <AdminRanking students={students} />}
            {adminPage === "BAAK Portal Log" && <BAAKPortalLog logs={logs} />}
          </>
        ) : (
          <>
            <UserSidebar active={userPage} setActive={setUserPage} account={currentAccount} isOpen={sidebarOpen} onClose={() => setSidebarOpen(false)} />
            {userPage === "Dashboard" && <UserDashboard account={currentAccount} myDocs={myDocs} registration={myRegistration} />}
            {userPage === "Profil" && <UserProfilePage account={currentAccount} registration={myRegistration} onSave={(d) => setRegistrations({...registrations, [currentAccount.tempId]: d})} />}
            {userPage === "Jalur Seleksi" && <UserSelectionTrack student={myStudent} onSelectTrack={(t) => handleUpdateTrack(currentAccount.tempId, t)} />}
            {userPage === "Pembayaran" && <PaymentPage account={currentAccount} registration={myRegistration} onPaymentComplete={(f) => {
              setFileStore({...fileStore, [currentAccount.tempId]: {...fileStore[currentAccount.tempId], financial: f}});
              handleUserUpload("financial", "uploaded", f);
            }} />}
            {userPage === "Dokumen Saya" && <UserDocuments account={currentAccount} myDocs={myDocs} onUserUpload={handleUserUpload} fileStore={fileStore} setFileStore={setFileStore} />}
            {userPage === "Verifikasi" && <UserVerification myDocs={myDocs} />}
            {userPage === "Hasil Seleksi" && <UserSelectionResult student={myStudent} />}
          </>
        )}
      </div>
    </div>
  );
}
