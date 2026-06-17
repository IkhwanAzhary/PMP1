import React, { useState } from "react";
import { Search, Filter, Save, CheckCircle2, XCircle, Clock } from "lucide-react";
import { StudentRecord, SelectionStatus } from "../../types";
import { inputCls, avatarColors } from "../../constants";

export function AdminSelection({
  students,
  onUpdateScore,
  onUpdateSelection
}: {
  students: StudentRecord[];
  onUpdateScore: (sid: string, scores: { exam: number, report: number, achievement: number }) => void;
  onUpdateSelection: (sid: string, status: SelectionStatus) => void;
}) {
  const [searchTerm, setSearchTerm] = useState("");
  const [selSid, setSelSid] = useState<string | null>(null);

  const filtered = students.filter(s =>
    s.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    s.tempId.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const selStudent = students.find(s => s.tempId === selSid);

  const [localScores, setLocalScores] = useState({ exam: 0, report: 0, achievement: 0 });

  React.useEffect(() => {
    if (selStudent) {
      setLocalScores({
        exam: selStudent.scores.exam,
        report: selStudent.scores.report,
        achievement: selStudent.scores.achievement
      });
    }
  }, [selSid, selStudent]);

  const handleSaveScores = () => {
    if (selSid) {
      onUpdateScore(selSid, localScores);
    }
  };

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-6">
        <h1 className="text-2xl font-black text-gray-900">Seleksi Mahasiswa Baru</h1>
        <p className="text-sm text-gray-500">Manajemen penilaian skor dan penetapan status kelulusan pendaftar.</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* List Pendaftar */}
        <div className="lg:col-span-1 bg-white rounded-2xl border border-gray-100 shadow-sm flex flex-col h-[600px]">
          <div className="p-4 border-b border-gray-50">
            <div className="relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" />
              <input
                type="text"
                placeholder="Cari nama atau ID..."
                className={`${inputCls} pl-9`}
                value={searchTerm}
                onChange={(e) => setSearchTerm(e.target.value)}
              />
            </div>
          </div>
          <div className="flex-1 overflow-y-auto p-2">
            {filtered.map(s => (
              <button
                key={s.tempId}
                onClick={() => setSelSid(s.tempId)}
                className={`w-full text-left p-3 rounded-xl transition-all mb-1 flex items-center gap-3 ${
                  selSid === s.tempId ? "bg-gray-900 text-white shadow-md" : "hover:bg-gray-50"
                }`}
              >
                <div className={`w-8 h-8 rounded-lg shrink-0 flex items-center justify-center font-bold text-xs ${
                  selSid === s.tempId ? "bg-white/20" : `${avatarColors[s.faculty] || "bg-gray-200"} text-white`
                }`}>
                  {s.avatar}
                </div>
                <div className="min-w-0 flex-1">
                  <p className="text-xs font-bold truncate">{s.name}</p>
                  <p className={`text-[10px] ${selSid === s.tempId ? "text-gray-400" : "text-gray-500"}`}>{s.track} · {s.tempId}</p>
                </div>
                <div className="text-right shrink-0">
                  <p className="text-[10px] font-bold">{s.scores.final.toFixed(1)}</p>
                  <span className={`text-[8px] font-black uppercase px-1.5 py-0.5 rounded ${
                    s.selectionStatus === "Lulus" ? "bg-teal-500/20 text-teal-400" :
                    s.selectionStatus === "Tidak Lulus" ? "bg-rose-500/20 text-rose-400" : "bg-gray-500/20 text-gray-400"
                  }`}>
                    {s.selectionStatus}
                  </span>
                </div>
              </button>
            ))}
          </div>
        </div>

        {/* Scoring Form */}
        <div className="lg:col-span-2 space-y-6">
          {selStudent ? (
            <>
              <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
                <div className="flex items-start justify-between mb-6">
                  <div>
                    <h3 className="text-base font-bold text-gray-900">{selStudent.name}</h3>
                    <p className="text-xs text-gray-500">{selStudent.faculty} · {selStudent.program}</p>
                  </div>
                  <div className="text-right">
                    <p className="text-[10px] font-bold text-gray-400 uppercase tracking-widest">Final Score</p>
                    <p className="text-3xl font-black text-blue-600">{selStudent.scores.final.toFixed(2)}</p>
                  </div>
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-6">
                  <div className="bg-slate-50 p-4 rounded-xl border border-slate-100">
                    <label className="text-[10px] font-bold text-gray-400 uppercase block mb-2">Exam Score (50%)</label>
                    <input
                      type="number"
                      className={inputCls}
                      value={localScores.exam}
                      onChange={(e) => setLocalScores({ ...localScores, exam: Number(e.target.value) })}
                    />
                  </div>
                  <div className="bg-slate-50 p-4 rounded-xl border border-slate-100">
                    <label className="text-[10px] font-bold text-gray-400 uppercase block mb-2">Report Score (30%)</label>
                    <input
                      type="number"
                      className={inputCls}
                      value={localScores.report}
                      onChange={(e) => setLocalScores({ ...localScores, report: Number(e.target.value) })}
                    />
                  </div>
                  <div className="bg-slate-50 p-4 rounded-xl border border-slate-100">
                    <label className="text-[10px] font-bold text-gray-400 uppercase block mb-2">Achievement (20%)</label>
                    <input
                      type="number"
                      className={inputCls}
                      value={localScores.achievement}
                      onChange={(e) => setLocalScores({ ...localScores, achievement: Number(e.target.value) })}
                    />
                  </div>
                </div>

                <button
                  onClick={handleSaveScores}
                  className="w-full bg-gray-900 text-white py-3 rounded-xl text-xs font-bold hover:bg-gray-800 transition-all flex items-center justify-center gap-2"
                >
                  <Save className="w-4 h-4" /> Simpan Perubahan Skor & Hitung Ulang
                </button>
              </div>

              <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
                <h3 className="text-sm font-bold text-gray-900 mb-4">Penetapan Hasil Seleksi</h3>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                  <button
                    onClick={() => onUpdateSelection(selSid!, "Lulus")}
                    className={`flex flex-col items-center justify-center p-4 rounded-2xl border-2 transition-all gap-2 ${
                      selStudent.selectionStatus === "Lulus" ? "border-teal-500 bg-teal-50" : "border-gray-50 hover:border-gray-200"
                    }`}
                  >
                    <CheckCircle2 className={`w-6 h-6 ${selStudent.selectionStatus === "Lulus" ? "text-teal-600" : "text-gray-300"}`} />
                    <span className={`text-xs font-bold ${selStudent.selectionStatus === "Lulus" ? "text-teal-900" : "text-gray-400"}`}>Lulus</span>
                  </button>
                  <button
                    onClick={() => onUpdateSelection(selSid!, "Cadangan")}
                    className={`flex flex-col items-center justify-center p-4 rounded-2xl border-2 transition-all gap-2 ${
                      selStudent.selectionStatus === "Cadangan" ? "border-amber-500 bg-amber-50" : "border-gray-50 hover:border-gray-200"
                    }`}
                  >
                    <Clock className={`w-6 h-6 ${selStudent.selectionStatus === "Cadangan" ? "text-amber-600" : "text-gray-300"}`} />
                    <span className={`text-xs font-bold ${selStudent.selectionStatus === "Cadangan" ? "text-amber-900" : "text-gray-400"}`}>Cadangan</span>
                  </button>
                  <button
                    onClick={() => onUpdateSelection(selSid!, "Tidak Lulus")}
                    className={`flex flex-col items-center justify-center p-4 rounded-2xl border-2 transition-all gap-2 ${
                      selStudent.selectionStatus === "Tidak Lulus" ? "border-rose-500 bg-rose-50" : "border-gray-50 hover:border-gray-200"
                    }`}
                  >
                    <XCircle className={`w-6 h-6 ${selStudent.selectionStatus === "Tidak Lulus" ? "text-rose-600" : "text-gray-300"}`} />
                    <span className={`text-xs font-bold ${selStudent.selectionStatus === "Tidak Lulus" ? "text-rose-900" : "text-gray-400"}`}>Tidak Lulus</span>
                  </button>
                </div>
              </div>
            </>
          ) : (
            <div className="bg-white p-12 rounded-2xl border border-dashed border-gray-200 flex flex-col items-center justify-center text-center">
              <div className="w-16 h-16 bg-gray-50 rounded-full flex items-center justify-center mb-4">
                <Filter className="w-8 h-8 text-gray-300" />
              </div>
              <p className="text-gray-400 text-sm font-medium">Pilih pendaftar dari daftar sebelah kiri untuk memulai penilaian.</p>
            </div>
          )}
        </div>
      </div>
    </main>
  );
}
