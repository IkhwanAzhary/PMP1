import React from "react";
import { CheckCircle2, Info, MapPin } from "lucide-react";
import { StudentRecord, AdmissionTrack } from "../../types";
import { ADMISSION_TRACKS } from "../../constants";

export function UserSelectionTrack({
  student,
  onSelectTrack
}: {
  student: StudentRecord;
  onSelectTrack: (track: AdmissionTrack) => void;
}) {
  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-6">
        <h1 className="text-2xl font-black text-gray-900">Jalur Seleksi Pendaftaran</h1>
        <p className="text-sm text-gray-500">Pilih jalur seleksi yang sesuai dengan kualifikasi dan persyaratan Anda.</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4 max-w-4xl">
        {ADMISSION_TRACKS.map((t) => {
          const isSelected = student.track === t.id;
          return (
            <div
              key={t.id}
              className={`p-6 rounded-2xl border-2 transition-all cursor-pointer bg-white ${
                isSelected ? "border-blue-600 shadow-lg shadow-blue-50" : "border-gray-100 hover:border-gray-200"
              }`}
              onClick={() => onSelectTrack(t.id)}
            >
              <div className="flex justify-between items-start mb-4">
                <div className={`p-3 rounded-xl ${isSelected ? "bg-blue-600 text-white" : "bg-gray-50 text-gray-400"}`}>
                  <MapPin className="w-6 h-6" />
                </div>
                {isSelected && (
                  <span className="flex items-center gap-1 text-[10px] font-bold text-blue-600 bg-blue-50 px-2 py-1 rounded-full uppercase">
                    Terpilih <CheckCircle2 className="w-3 h-3" />
                  </span>
                )}
              </div>
              <h3 className="text-lg font-bold text-gray-900 mb-2">{t.label}</h3>
              <p className="text-xs text-gray-500 leading-relaxed mb-4">{t.desc}</p>

              <div className="bg-slate-50 p-3 rounded-xl flex items-start gap-2">
                <Info className="w-4 h-4 text-gray-400 shrink-0 mt-0.5" />
                <p className="text-[10px] text-gray-400 leading-relaxed">
                  {t.id === "Mandiri" ? "Diperlukan tes tulis di kampus." :
                   t.id === "Prestasi" ? "Wajib upload sertifikat prestasi." :
                   "Persyaratan dokumen tambahan berlaku."}
                </p>
              </div>
            </div>
          );
        })}
      </div>
    </main>
  );
}
