import React from "react";
import { StudentRecord } from "../../types";
import { avatarColors } from "../../constants";

export function AdminStudents({ students }: { students: StudentRecord[] }) {
  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-5">
        <h1 className="text-[24px] font-black text-gray-900">Daftar Rekor Mahasiswa & Calon Mahasiswa</h1>
        <p className="text-xs text-gray-400 mt-0.5">NPM otomatis terbit dari sistem jika kelayakan berkas telah disetujui penuh (100%).</p>
      </div>

      <div className="bg-white border border-gray-100 shadow-sm rounded-2xl overflow-hidden">
        <table className="w-full text-left border-collapse">
          <thead>
            <tr className="border-b border-gray-100 bg-gray-50/50">
              <th className="p-4 text-[11px] font-bold uppercase text-gray-400">Identitas User</th>
              <th className="p-4 text-[11px] font-bold uppercase text-gray-400 hidden md:table-cell">ID / NPM Registrasi</th>
              <th className="p-4 text-[11px] font-bold uppercase text-gray-400 hidden lg:table-cell">Peminatan Fakultas</th>
              <th className="p-4 text-[11px] font-bold uppercase text-gray-400 hidden md:table-cell">Validasi Berkas</th>
              <th className="p-4 text-[11px] font-bold uppercase text-gray-400">Status Siklus</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-gray-100 text-xs">
            {students.map((st) => (
              <tr key={st.tempId} className="hover:bg-gray-50/50">
                <td className="p-4 flex items-center gap-2.5">
                  <div className={`w-8 h-8 rounded-lg ${avatarColors[st.faculty] || "bg-gray-600"} text-white font-bold flex items-center justify-center text-xs`}>{st.avatar}</div>
                  <div>
                    <p className="font-bold text-gray-900">{st.name}</p>
                    <p className="text-gray-400 text-[11px]">{st.email}</p>
                  </div>
                </td>
                <td className="p-4 hidden md:table-cell">
                  {st.npm ? (
                    <span className="font-mono font-bold text-teal-600 bg-teal-50 px-2 py-1 rounded-md border border-teal-200">{st.npm}</span>
                  ) : (
                    <div>
                      <p className="font-mono font-semibold text-gray-700">{st.tempId}</p>
                      <p className="text-[10px] text-amber-600 font-medium">NPM Belum Terbit</p>
                    </div>
                  )}
                </td>
                <td className="p-4 hidden lg:table-cell">
                  <p className="font-semibold text-gray-800">{st.faculty}</p>
                  <p className="text-[11px] text-gray-400">{st.program || "Belum Mengisi Profil"}</p>
                </td>
                <td className="p-4 font-medium text-gray-600 hidden md:table-cell">{st.docsUploaded} / 7 Komponen</td>
                <td className="p-4">
                  <span className={`text-[10px] font-extrabold px-2 py-0.5 rounded border ${st.status === "Complete" ? "bg-teal-50 text-teal-700 border-teal-100" : "bg-amber-50 text-amber-700 border-amber-100"}`}>
                    {st.status}
                  </span>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </main>
  );
}
