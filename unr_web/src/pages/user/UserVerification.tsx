import React from "react";
import { DOC_TYPES, sdCfg } from "../../constants";
import { DocStatus } from "../../types";

export function UserVerification({ myDocs }: { myDocs: Record<string, DocStatus> }) {
  const verifiedCount = Object.values(myDocs).filter(v => v === "verified").length;
  const total = 7;
  const pct = Math.round((verifiedCount / total) * 100);

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-4">
        <h1 className="text-[24px] font-black text-gray-900">Alur Capaian Verifikasi</h1>
        <p className="text-xs text-gray-400 mt-0.5">Pantau ketepatan data Anda. Status diproses secara berurutan demi keabsahan data.</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-5 items-start max-w-4xl">
        <div className="md:col-span-2 bg-white border border-gray-100 rounded-2xl p-5 shadow-sm">
          <h3 className="text-xs font-bold text-gray-900 uppercase mb-3">Kondisi Validasi Saat Ini</h3>
          <div className="flex flex-col gap-2">
            {DOC_TYPES.map((doc) => {
              const status = myDocs[doc.id] ?? "missing";
              const cfg = sdCfg[status];
              return (
                <div key={doc.id} className="flex items-center justify-between p-2.5 bg-gray-50/50 rounded-xl border text-xs">
                  <span className="font-medium text-gray-700">{doc.title}</span>
                  <span className={`text-[9px] font-bold px-2 py-0.5 rounded-full border ${cfg.badge}`}>{cfg.label}</span>
                </div>
              );
            })}
          </div>
        </div>

        <div className="bg-gray-900 text-white rounded-2xl p-4 shadow-md flex flex-col gap-4">
          <div>
            <p className="text-[10px] uppercase font-bold text-blue-300 tracking-wider">Metrik Total</p>
            <p className="text-[32px] font-black leading-none mt-1">{pct}%</p>
            <p className="text-[11px] text-gray-400 mt-1">{verifiedCount} dari 7 syarat tervalidasi</p>
          </div>
          <div className="w-full bg-white/10 rounded-full h-1.5"><div className="bg-teal-400 h-1.5 rounded-full transition-all" style={{ width: `${pct}%` }} /></div>
          {pct === 100 ? (
            <p className="text-[11px] text-teal-300 font-bold bg-teal-950/50 p-2 rounded-lg border border-teal-900">✓ Seluruh berkas berstatus valid. NPM resmi Anda diterbitkan otomatis.</p>
          ) : (
            <p className="text-[11px] text-gray-400 leading-normal">Menunggu persetujuan sisa komponen dokumen oleh Admin BAAK sebelum pengesahan nomor induk mahasiswa.</p>
          )}
        </div>
      </div>
    </main>
  );
}
