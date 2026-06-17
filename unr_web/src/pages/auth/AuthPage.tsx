import React, { useState } from "react";
import { Account, AdmissionTrack } from "../../types";
import { facultyOptions, inputCls, ADMISSION_TRACKS } from "../../constants";

export function AuthPage({
  accounts,
  onLogin,
  onRegister,
}: {
  accounts: Account[];
  onLogin: (a: Account) => void;
  onRegister: (a: Account & { track: AdmissionTrack }) => void;
}) {
  const [isReg, setIsReg] = useState(false);
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [fac, setFac] = useState(facultyOptions[0]);
  const [track, setTrack] = useState<AdmissionTrack>("Mandiri");

  const submitReg = (e: React.FormEvent) => {
    e.preventDefault();
    if (!name || !email) return;
    const randId = "REG-" + String(Math.floor(10000 + Math.random() * 90000));
    onRegister({
      name,
      email,
      role: "user",
      tempId: randId,
      faculty: fac,
      avatar: name.slice(0, 2).toUpperCase(),
      track
    });
  };

  return (
    <div
      className="min-h-screen bg-gradient-to-br from-[#0d1b2a] via-[#1a3050] to-[#0d1b2a] flex items-center justify-center p-6 relative overflow-hidden"
      style={{ fontFamily: "'Inter', sans-serif" }}
    >
      <div className="absolute top-[-80px] left-[-80px] w-80 h-80 rounded-full border border-white/5 pointer-events-none" />
      <div className="absolute bottom-[-60px] right-[-60px] w-96 h-96 rounded-full border border-white/5 pointer-events-none" />

      <div className="w-full max-w-md bg-white rounded-3xl shadow-2xl overflow-hidden flex flex-col p-8 text-gray-800 relative z-10">
        <div className="text-center mb-7">
          <div className="inline-block bg-amber-400 text-slate-900 px-3 py-1 rounded-lg font-black text-xs mb-3 shadow-sm">PORTAL ADMISI</div>
          <h2 className="text-2xl font-black text-gray-900 tracking-tight">Universitas Nusantara Raya</h2>
          <p className="text-xs text-gray-400 mt-1.5">Sistem Validasi Berkas PMB Terintegrasi</p>
        </div>

        {!isReg ? (
          <div>
            <div className="mb-4 bg-slate-50 border border-gray-100 p-4 rounded-2xl">
              <p className="text-[10px] font-bold text-gray-400 uppercase mb-3 tracking-wider">Pilih Akun Demo Quick Login</p>
              <div className="flex flex-col gap-2.5">
                {accounts.map((acc) => (
                  <button
                    key={acc.email}
                    onClick={() => onLogin(acc)}
                    className="w-full text-left bg-white border border-gray-200 hover:border-blue-300 hover:shadow-md p-3.5 rounded-xl transition-all duration-200 flex items-center justify-between shadow-sm group"
                  >
                    <div className="flex items-center gap-3">
                      <div className={`w-8 h-8 rounded-lg flex items-center justify-center font-bold text-white text-xs shrink-0 ${acc.role === "admin" ? "bg-gray-900" : "bg-blue-600"}`}>
                        {acc.avatar}
                      </div>
                      <div>
                        <p className="text-xs font-bold text-gray-800 group-hover:text-blue-600 transition-colors">{acc.name}</p>
                        <p className="text-[10px] text-gray-400 font-mono mt-0.5">{acc.email}</p>
                      </div>
                    </div>
                    <span
                      className={`text-[9px] font-extrabold uppercase px-2.5 py-1 rounded-lg border ${
                        acc.role === "admin" ? "bg-gray-900 text-white border-gray-800" : "bg-blue-600 text-white border-blue-500"
                      }`}
                    >
                      {acc.role}
                    </span>
                  </button>
                ))}
              </div>
            </div>
            <button
              onClick={() => setIsReg(true)}
              className="w-full border border-dashed border-gray-300 text-gray-500 hover:text-gray-700 hover:border-gray-400 py-2.5 rounded-xl text-xs font-semibold transition-all duration-200"
            >
              Buat Akun Mahasiswa Baru
            </button>
          </div>
        ) : (
          <form onSubmit={submitReg} className="flex flex-col gap-3">
            <div>
              <label className="text-[11px] font-bold text-gray-500 uppercase block mb-1">Nama Lengkap</label>
              <input type="text" required value={name} onChange={(e) => setName(e.target.value)} className={inputCls} placeholder="John Doe" />
            </div>
            <div>
              <label className="text-[11px] font-bold text-gray-500 uppercase block mb-1">Alamat Email</label>
              <input type="email" required value={email} onChange={(e) => setEmail(e.target.value)} className={inputCls} placeholder="john@example.com" />
            </div>
            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="text-[11px] font-bold text-gray-500 uppercase block mb-1">Fakultas</label>
                <select value={fac} onChange={(e) => setFac(e.target.value)} className={inputCls}>
                  {facultyOptions.map((f) => <option key={f} value={f}>{f}</option>)}
                </select>
              </div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 uppercase block mb-1">Jalur</label>
                <select value={track} onChange={(e) => setTrack(e.target.value as AdmissionTrack)} className={inputCls}>
                  {ADMISSION_TRACKS.map((t) => <option key={t.id} value={t.id}>{t.id}</option>)}
                </select>
              </div>
            </div>
            <button
              type="submit"
              className="w-full bg-blue-600 text-white text-xs font-bold py-3 rounded-xl hover:bg-blue-700 transition-all duration-200 mt-2 shadow-md shadow-blue-100"
            >
              Daftar & Masuk
            </button>
            <button type="button" onClick={() => setIsReg(false)} className="w-full text-center text-xs text-gray-400 hover:underline">
              Kembali ke Login
            </button>
          </form>
        )}
      </div>
    </div>
  );
}
