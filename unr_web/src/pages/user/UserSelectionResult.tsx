import React from "react";
import { Award, CheckCircle2, XCircle, Clock, Trophy, BarChart2 } from "lucide-react";
import { StudentRecord } from "../../types";

export function UserSelectionResult({ student }: { student: StudentRecord }) {
  const isPending = student.selectionStatus === "Pending";
  const isLulus = student.selectionStatus === "Lulus";
  const isCadangan = student.selectionStatus === "Cadangan";
  const isGagal = student.selectionStatus === "Tidak Lulus";

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-6">
        <h1 className="text-2xl font-black text-gray-900">Hasil Seleksi Akademik</h1>
        <p className="text-sm text-gray-500">Informasi pengumuman hasil seleksi dan detail skor penilaian.</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 max-w-5xl">
        {/* Status Card */}
        <div className="lg:col-span-2 space-y-6">
          <div className={`p-8 rounded-3xl border-b-8 shadow-xl ${
            isLulus ? "bg-teal-600 border-teal-800 text-white" :
            isCadangan ? "bg-amber-500 border-amber-700 text-white" :
            isGagal ? "bg-rose-600 border-rose-800 text-white" :
            "bg-slate-800 border-slate-900 text-white"
          }`}>
            <div className="flex items-center gap-4 mb-6">
              <div className="bg-white/20 p-4 rounded-2xl">
                {isLulus ? <Trophy className="w-10 h-10" /> :
                 isCadangan ? <Clock className="w-10 h-10" /> :
                 isGagal ? <XCircle className="w-10 h-10" /> :
                 <BarChart2 className="w-10 h-10" />}
              </div>
              <div>
                <p className="text-xs font-bold text-white/60 uppercase tracking-widest">Status Pengumuman</p>
                <h2 className="text-3xl font-black tracking-tight">
                  {isLulus ? "SELAMAT! ANDA LULUS" :
                   isCadangan ? "ANDA MASUK CADANGAN" :
                   isGagal ? "MOHON MAAF, TIDAK LULUS" :
                   "SEDANG DIPROSES"}
                </h2>
              </div>
            </div>

            <p className="text-sm text-white/80 leading-relaxed mb-6">
              {isLulus ? "Berdasarkan hasil seleksi administratif dan akademik, Anda dinyatakan LULUS sebagai calon mahasiswa Universitas Nusantara Raya. Silakan lakukan daftar ulang." :
               isCadangan ? "Anda berada dalam daftar tunggu. Silakan pantau berkala jika ada kuota tambahan yang tersedia dari pendaftar yang tidak melakukan daftar ulang." :
               isGagal ? "Jangan patah semangat. Anda masih memiliki kesempatan untuk mencoba di gelombang pendaftaran berikutnya atau melalui jalur yang berbeda." :
               "Skor Anda sedang dalam tahap review oleh tim seleksi BAAK. Hasil akan diumumkan segera setelah proses penilaian selesai."}
            </p>

            {isLulus && (
              <div className="bg-white/10 p-4 rounded-2xl border border-white/10 flex items-center justify-between">
                <div>
                  <p className="text-[10px] font-bold text-teal-200 uppercase">Langkah Selanjutnya</p>
                  <p className="text-xs font-bold">Segera Selesaikan Pembayaran UKT & Registrasi</p>
                </div>
                <Award className="w-8 h-8 text-teal-300" />
              </div>
            )}
          </div>

          {/* Scores Breakdown */}
          <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
            <h3 className="text-sm font-bold text-gray-900 mb-6 flex items-center gap-2">
               <Award className="w-4 h-4 text-blue-600" /> Transparansi Penilaian
            </h3>
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-6">
               <div className="text-center">
                 <p className="text-[10px] font-bold text-gray-400 uppercase mb-2">Ujian (50%)</p>
                 <p className="text-2xl font-black text-gray-900">{student.scores.exam}</p>
                 <div className="h-1.5 w-16 bg-blue-100 rounded-full mx-auto mt-2 overflow-hidden">
                   <div className="h-full bg-blue-600" style={{ width: `${student.scores.exam}%` }} />
                 </div>
               </div>
               <div className="text-center">
                 <p className="text-[10px] font-bold text-gray-400 uppercase mb-2">Rapor (30%)</p>
                 <p className="text-2xl font-black text-gray-900">{student.scores.report}</p>
                 <div className="h-1.5 w-16 bg-teal-100 rounded-full mx-auto mt-2 overflow-hidden">
                   <div className="h-full bg-teal-500" style={{ width: `${student.scores.report}%` }} />
                 </div>
               </div>
               <div className="text-center">
                 <p className="text-[10px] font-bold text-gray-400 uppercase mb-2">Prestasi (20%)</p>
                 <p className="text-2xl font-black text-gray-900">{student.scores.achievement}</p>
                 <div className="h-1.5 w-16 bg-purple-100 rounded-full mx-auto mt-2 overflow-hidden">
                   <div className="h-full bg-purple-600" style={{ width: `${student.scores.achievement}%` }} />
                 </div>
               </div>
            </div>
            <div className="mt-8 pt-6 border-t border-gray-50 flex items-center justify-between">
              <div>
                <p className="text-xs font-bold text-gray-900">Final Aggregate Score</p>
                <p className="text-[10px] text-gray-400">Dihitung otomatis berdasarkan formula PMB</p>
              </div>
              <div className="bg-blue-600 text-white px-4 py-2 rounded-xl text-xl font-black shadow-lg shadow-blue-100">
                {student.scores.final.toFixed(2)}
              </div>
            </div>
          </div>
        </div>

        {/* Info Box */}
        <div className="space-y-4">
          <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
            <h4 className="text-[11px] font-bold text-gray-400 uppercase mb-4 tracking-widest">Informasi Jalur</h4>
            <div className="flex items-center gap-3 p-3 bg-slate-50 rounded-xl">
               <div className="p-2 bg-white rounded-lg shadow-sm"><CheckCircle2 className="w-5 h-5 text-blue-600" /></div>
               <div>
                 <p className="text-xs font-bold text-gray-900">{student.track}</p>
                 <p className="text-[10px] text-gray-500">Jalur pendaftaran aktif</p>
               </div>
            </div>
          </div>

          <div className="bg-amber-50 border border-amber-200 p-5 rounded-2xl">
             <h4 className="text-[11px] font-bold text-amber-800 uppercase mb-2">Catatan Panitia</h4>
             <p className="text-[11px] text-amber-700 leading-relaxed">
               Hasil seleksi bersifat mutlak dan tidak dapat diganggu gugat. Data dihitung secara sistematis berdasarkan input nilai yang valid.
             </p>
          </div>
        </div>
      </div>
    </main>
  );
}
