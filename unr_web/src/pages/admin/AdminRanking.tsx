import React from "react";
import { Award, TrendingUp, Trophy, User } from "lucide-react";
import { StudentRecord } from "../../types";
import { avatarColors } from "../../constants";

export function AdminRanking({ students }: { students: StudentRecord[] }) {
  // Sort by final score descending
  const sorted = [...students].sort((a, b) => b.scores.final - a.scores.final);

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-6 flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-black text-gray-900">Ranking & Hasil Akhir</h1>
          <p className="text-sm text-gray-500">Urutan pendaftar berdasarkan perhitungan formula skor akhir (Final Score).</p>
        </div>
        <div className="flex gap-2">
           <div className="bg-white px-4 py-2 rounded-xl border border-gray-100 shadow-sm text-center">
             <p className="text-[10px] font-bold text-gray-400 uppercase">Top Score</p>
             <p className="text-sm font-black text-blue-600">{sorted[0]?.scores.final.toFixed(1) || 0}</p>
           </div>
           <div className="bg-white px-4 py-2 rounded-xl border border-gray-100 shadow-sm text-center">
             <p className="text-[10px] font-bold text-gray-400 uppercase">Avg Score</p>
             <p className="text-sm font-black text-gray-900">
               {(sorted.reduce((acc, s) => acc + s.scores.final, 0) / (sorted.length || 1)).toFixed(1)}
             </p>
           </div>
        </div>
      </div>

      <div className="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
        <table className="w-full text-left border-collapse">
          <thead>
            <tr className="bg-gray-50/50 border-b border-gray-100">
              <th className="p-4 text-[10px] font-black uppercase text-gray-400 text-center w-16">Rank</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400">Pendaftar</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400">Jalur</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400 text-center">Exam</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400 text-center">Report</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400 text-center">Achiev.</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400 text-center">Final Score</th>
              <th className="p-4 text-[10px] font-black uppercase text-gray-400">Status</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-gray-50 text-xs">
            {sorted.map((s, idx) => {
              const isTop3 = idx < 3;
              return (
                <tr key={s.tempId} className={`hover:bg-slate-50/50 transition-colors ${isTop3 ? "bg-blue-50/20" : ""}`}>
                  <td className="p-4 text-center">
                    {idx === 0 ? <Trophy className="w-5 h-5 text-amber-500 mx-auto" /> :
                     idx === 1 ? <Trophy className="w-5 h-5 text-gray-400 mx-auto" /> :
                     idx === 2 ? <Trophy className="w-5 h-5 text-amber-700 mx-auto" /> :
                     <span className="font-mono font-bold text-gray-400">#{idx + 1}</span>}
                  </td>
                  <td className="p-4">
                    <div className="flex items-center gap-3">
                      <div className={`w-8 h-8 rounded-lg ${avatarColors[s.faculty]} text-white flex items-center justify-center font-bold text-[10px]`}>{s.avatar}</div>
                      <div>
                        <p className="font-bold text-gray-900">{s.name}</p>
                        <p className="text-[10px] text-gray-400">{s.tempId}</p>
                      </div>
                    </div>
                  </td>
                  <td className="p-4">
                    <span className="font-medium text-gray-600">{s.track}</span>
                  </td>
                  <td className="p-4 text-center font-medium text-gray-500">{s.scores.exam}</td>
                  <td className="p-4 text-center font-medium text-gray-500">{s.scores.report}</td>
                  <td className="p-4 text-center font-medium text-gray-500">{s.scores.achievement}</td>
                  <td className="p-4 text-center">
                    <span className="px-2 py-1 bg-blue-50 text-blue-700 rounded-lg font-black">{s.scores.final.toFixed(2)}</span>
                  </td>
                  <td className="p-4">
                    <span className={`text-[10px] font-extrabold px-2 py-0.5 rounded border ${
                      s.selectionStatus === "Lulus" ? "bg-teal-50 text-teal-700 border-teal-100" :
                      s.selectionStatus === "Cadangan" ? "bg-amber-50 text-amber-700 border-amber-100" :
                      s.selectionStatus === "Tidak Lulus" ? "bg-rose-50 text-rose-700 border-rose-100" :
                      "bg-gray-50 text-gray-500 border-gray-100"
                    }`}>
                      {s.selectionStatus}
                    </span>
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
    </main>
  );
}
