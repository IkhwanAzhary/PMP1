import React from "react";
import { Clock, CheckCircle2 } from "lucide-react";
import { Account, DocStatus, RegistrationData } from "../../types";
import { DOC_TYPES, sdCfg } from "../../constants";

export function UserDashboard({
  account,
  myDocs,
  registration,
}: {
  account: Account;
  myDocs: Record<string, DocStatus>;
  registration?: RegistrationData;
}) {
  const verifiedCount = Object.values(myDocs).filter(v => v === "verified").length;
  const pct = Math.round((verifiedCount / 7) * 100);

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="flex items-center justify-between mb-5">
        <div>
          <h1 className="text-[24px] font-black text-gray-900">Dashboard Utama Admisi</h1>
          <p className="text-gray-500 text-[12px] mt-0.5">Sistem Validasi Akademik Universitas Nusantara Raya.</p>
        </div>
      </div>

      <div className="bg-[#0d1b2a] text-white p-5 rounded-2xl shadow-lg mb-5 flex items-center justify-between gap-6">
        <div className="flex-1">
          <p className="text-[10px] font-bold text-blue-300 uppercase tracking-wide mb-1">Status Keanggotaan Kampus</p>
          {account.npm ? (
            <div>
              <h2 className="text-xl font-black text-teal-400 tracking-tight">Selamat! NPM Resmi Anda Telah Terbit</h2>
              <p className="text-xs text-gray-300 mt-1">Seluruh 7 berkas syarat pendaftaran telah dinyatakan lolos validasi BAAK.</p>
              <div className="mt-4 inline-block bg-teal-500 text-slate-900 font-mono font-black text-base px-4 py-1.5 rounded-xl shadow-md">
                NPM: {account.npm}
              </div>
            </div>
          ) : (
            <div>
              <h2 className="text-lg font-bold text-amber-400 tracking-tight">Nomor Pokok Mahasiswa (NPM) Belum Terbit</h2>
              <p className="text-xs text-gray-300 mt-1">NPM resmi hanya akan diterbitkan apabila progres verifikasi berkas wajib mencapai <span className="font-bold text-white">100% (7/7 Berkas Valid)</span>.</p>
              <div className="mt-3 inline-flex items-center gap-1.5 bg-white/10 px-3 py-1 rounded-lg text-[11px] font-mono text-gray-300">
                <Clock className="w-3.5 h-3.5 text-amber-400 animate-spin" /> ID Sementara: {account.tempId}
              </div>
            </div>
          )}
        </div>
        <div className="bg-white/5 border border-white/10 rounded-2xl p-4 text-center shrink-0">
          <p className="text-[32px] font-black leading-none text-teal-400">{pct}%</p>
          <p className="text-[9px] uppercase font-bold text-gray-400 mt-1">Berkas Valid</p>
        </div>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="bg-white border border-gray-100 rounded-2xl p-4 md:col-span-2 shadow-sm">
          <h3 className="text-xs font-bold text-gray-900 uppercase mb-3">Informasi Kelengkapan Berkas</h3>
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
            {DOC_TYPES.map((d) => {
              const status = myDocs[d.id] ?? "missing";
              const cfg = sdCfg[status];
              return (
                <div key={d.id} className="flex items-center justify-between p-3 bg-gray-50 border rounded-xl text-xs">
                  <span className="text-gray-700 font-medium truncate max-w-[150px]">{d.title}</span>
                  <span className={`text-[9px] font-bold px-2 py-0.5 rounded-full border ${cfg.badge}`}>{cfg.label}</span>
                </div>
              );
            })}
          </div>
        </div>

        <div className="bg-white border border-gray-100 rounded-2xl p-4 flex flex-col justify-between shadow-sm">
          <div>
            <h3 className="text-xs font-bold text-gray-400 uppercase mb-1">Kelengkapan Profil</h3>
            <p className="text-xs font-bold text-gray-900">{registration ? "Biodata Lengkap Tersimpan" : "Biodata Belum Diisi"}</p>
            <p className="text-[11px] text-gray-400 mt-1 leading-normal">Pastikan biodata terisi penuh pada menu profil agar sinkronisasi data nasional berjalan mulus.</p>
          </div>
          <div className="h-[1px] bg-gray-100 my-2" />
          <p className="text-[11px] font-mono text-blue-600 font-semibold">Prodi: {registration?.major || "Belum dipilih"}</p>
        </div>
      </div>
    </main>
  );
}
