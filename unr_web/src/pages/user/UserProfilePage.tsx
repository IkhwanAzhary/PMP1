import React, { useState } from "react";
import { Edit2, Circle } from "lucide-react";
import { Account, RegistrationData } from "../../types";
import { facultyOptions, majorsByFaculty, inputCls } from "../../constants";

export function UserProfilePage({
  account,
  registration,
  onSave,
}: {
  account: Account;
  registration?: RegistrationData;
  onSave: (d: RegistrationData) => void;
}) {
  const [isEditing, setIsEditing] = useState(false);

  const [fn, setFn]   = useState(registration?.fullName ?? account.name);
  const [nik, setNik] = useState(registration?.nik ?? "");
  const [city, setCity] = useState(registration?.city ?? "");
  const [dob, setDob]   = useState(registration?.dob ?? "");
  const [gen, setGen]   = useState(registration?.gender ?? "Male");
  const [adr, setAdr]   = useState(registration?.address ?? "");
  const [phone, setPhone] = useState(registration?.phone ?? "");

  const [fac, setFac]   = useState(registration?.faculty ?? account.faculty ?? facultyOptions[0]);
  const [maj, setMaj]   = useState(registration?.major ?? "");
  const [intk, setIntk] = useState(registration?.intake ?? "");
  const [shf, setShf]   = useState(registration?.shift ?? "");

  const [sch, setSch]   = useState(registration?.schoolName ?? "");
  const [schC, setSchC] = useState(registration?.schoolCity ?? "");
  const [grad, setGrad] = useState(registration?.graduationYear ?? "");
  const [gpa, setGpa]   = useState(registration?.gpa ?? "");

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    onSave({ fullName: fn, nik, city, dob, gender: gen, address: adr, phone, faculty: fac, major: maj, intake: intk, shift: shf, schoolName: sch, schoolCity: schC, graduationYear: grad, gpa, submittedAt: new Date().toLocaleDateString("id-ID") });
    setIsEditing(false);
  };

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="flex items-center justify-between mb-5">
        <div>
          <h1 className="text-[24px] font-black text-gray-900 tracking-tight">Profil Lengkap Mahasiswa</h1>
          <p className="text-gray-500 text-[12px] mt-0.5">Manajemen pengisian rekam biodata induk Universitas Nusantara Raya.</p>
        </div>
        {!isEditing && (
          <button
            type="button"
            onClick={() => setIsEditing(true)}
            className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-xl text-xs font-bold transition-all duration-200 shadow-md shadow-blue-100"
          >
            <Edit2 className="w-3.5 h-3.5" /> Edit & Lengkapi Profil
          </button>
        )}
      </div>

      {!isEditing ? (
        <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-6 max-w-4xl flex flex-col gap-5">
          <div className="flex items-center gap-3.5 bg-gray-50 p-4 rounded-xl border border-gray-100">
            <div className="w-12 h-12 bg-blue-600 text-white font-bold text-lg rounded-xl flex items-center justify-center">{account.avatar}</div>
            <div>
              <h2 className="text-sm font-bold text-gray-900">{registration?.fullName || account.name}</h2>
              <p className="text-[11px] font-mono text-gray-400 mt-0.5">
                {account.npm ? `NPM RESMI: ${account.npm}` : `ID Pendaftaran Sementara: ${account.tempId}`}
              </p>
            </div>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div className="bg-white border border-gray-100 rounded-xl p-4 text-xs">
              <h3 className="font-bold text-blue-600 uppercase tracking-wide mb-2 border-b pb-1">1. Informasi Pribadi</h3>
              <div className="flex flex-col gap-2">
                <div className="flex justify-between"><span className="text-gray-400">Nama Sesuai KTP:</span><span className="font-semibold text-gray-800">{registration?.fullName || account.name}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">NIK Penduduk:</span><span className="font-semibold text-gray-800">{registration?.nik || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Tempat Lahir:</span><span className="font-semibold text-gray-800">{registration?.city || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Tanggal Lahir:</span><span className="font-semibold text-gray-800">{registration?.dob || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Jenis Kelamin:</span><span className="font-semibold text-gray-800">{registration?.gender === "Male" ? "Laki-laki" : registration?.gender === "Female" ? "Perempuan" : "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">No. HP:</span><span className="font-semibold text-gray-800">{registration?.phone || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Alamat Rumah:</span><span className="font-semibold text-gray-800 truncate max-w-[180px]">{registration?.address || "—"}</span></div>
              </div>
            </div>

            <div className="bg-white border border-gray-100 rounded-xl p-4 text-xs">
              <h3 className="font-bold text-blue-600 uppercase tracking-wide mb-2 border-b pb-1">2. Peminatan Fakultas</h3>
              <div className="flex flex-col gap-2">
                <div className="flex justify-between"><span className="text-gray-400">Fakultas Pilihan:</span><span className="font-semibold text-gray-800">{registration?.faculty || account.faculty || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Program Studi:</span><span className="font-semibold text-gray-800">{registration?.major || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Gelombang Masuk:</span><span className="font-semibold text-gray-800">{registration?.intake || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Kelas / Shift:</span><span className="font-semibold text-gray-800">{registration?.shift || "—"}</span></div>
              </div>
            </div>

            <div className="bg-white border border-gray-100 rounded-xl p-4 text-xs md:col-span-2">
              <h3 className="font-bold text-blue-600 uppercase tracking-wide mb-2 border-b pb-1">3. Latar Belakang Pendidikan Asal</h3>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-x-6 gap-y-2">
                <div className="flex justify-between"><span className="text-gray-400">Nama Sekolah Asal:</span><span className="font-semibold text-gray-800">{registration?.schoolName || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Tahun Kelulusan:</span><span className="font-semibold text-gray-800">{registration?.graduationYear || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Kota Sekolah:</span><span className="font-semibold text-gray-800">{registration?.schoolCity || "—"}</span></div>
                <div className="flex justify-between"><span className="text-gray-400">Rata-rata Nilai Kelulusan:</span><span className="font-bold text-teal-600">{registration?.gpa || "—"}</span></div>
              </div>
            </div>
          </div>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="bg-white border border-gray-100 shadow-sm rounded-2xl p-6 flex flex-col gap-5 max-w-4xl">
          <div>
            <h3 className="text-xs font-bold text-blue-600 uppercase mb-3 flex items-center gap-1"><Circle className="w-1.5 h-1.5 fill-blue-600 stroke-none" /> 1. Biodata Utama</h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Nama Lengkap (Sesuai KTP)</label><input type="text" required placeholder="Nama lengkap" value={fn} onChange={(e) => setFn(e.target.value)} className={inputCls} /></div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Nomor Induk Kependudukan (NIK)</label><input type="text" placeholder="16 digit NIK" maxLength={16} value={nik} onChange={(e) => setNik(e.target.value)} className={inputCls} /></div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Tempat Lahir</label><input type="text" placeholder="Kota kelahiran" value={city} onChange={(e) => setCity(e.target.value)} className={inputCls} /></div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Tanggal Lahir</label><input type="date" value={dob} onChange={(e) => setDob(e.target.value)} className={inputCls} /></div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Jenis Kelamin</label>
                <select value={gen} onChange={(e) => setGen(e.target.value)} className={inputCls}>
                  <option value="Male">Laki-laki</option>
                  <option value="Female">Perempuan</option>
                </select>
              </div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Nomor HP / WhatsApp</label><input type="tel" placeholder="08xx-xxxx-xxxx" value={phone} onChange={(e) => setPhone(e.target.value)} className={inputCls} /></div>
              <div className="md:col-span-2"><label className="text-[11px] font-bold text-gray-500 block mb-1">Alamat Domisili Lengkap</label><input type="text" placeholder="Jl. ..., Kel. ..., Kec. ..., Kota ..." value={adr} onChange={(e) => setAdr(e.target.value)} className={inputCls} /></div>
            </div>
          </div>

          <hr className="border-gray-100" />

          <div>
            <h3 className="text-xs font-bold text-blue-600 uppercase mb-3 flex items-center gap-1"><Circle className="w-1.5 h-1.5 fill-blue-600 stroke-none" /> 2. Tujuan Program Pendidikan</h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Fakultas</label>
                <select value={fac} onChange={(e) => { setFac(e.target.value); setMaj(""); }} className={inputCls}>
                  <option value="">— Pilih Fakultas —</option>
                  {facultyOptions.map((f) => <option key={f} value={f}>{f}</option>)}
                </select>
              </div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Program Studi</label>
                <select value={maj} onChange={(e) => setMaj(e.target.value)} disabled={!fac} className={inputCls + " disabled:opacity-50"}>
                  <option value="">— Pilih Program Studi —</option>
                  {(majorsByFaculty[fac] ?? []).map((m) => <option key={m} value={m}>{m}</option>)}
                </select>
              </div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Gelombang / Periode Masuk</label>
                <select value={intk} onChange={(e) => setIntk(e.target.value)} className={inputCls}>
                  <option value="">— Pilih Gelombang —</option>
                  <option>Semester Ganjil 2026/2027</option>
                  <option>Semester Genap 2026/2027</option>
                  <option>Semester Ganjil 2027/2028</option>
                </select>
              </div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Kelas / Shift</label>
                <select value={shf} onChange={(e) => setShf(e.target.value)} className={inputCls}>
                  <option value="">— Pilih Shift —</option>
                  <option>Regular (Pagi)</option>
                  <option>Karyawan (Malam)</option>
                  <option>Weekend</option>
                </select>
              </div>
            </div>
          </div>

          <hr className="border-gray-100" />

          <div>
            <h3 className="text-xs font-bold text-blue-600 uppercase mb-3 flex items-center gap-1"><Circle className="w-1.5 h-1.5 fill-blue-600 stroke-none" /> 3. Asal Institusi / Sekolah</h3>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Nama Sekolah (SMA/SMK/MA)</label><input type="text" placeholder="SMAN 1 ..." value={sch} onChange={(e) => setSch(e.target.value)} className={inputCls} /></div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Kota Sekolah</label><input type="text" placeholder="Jakarta" value={schC} onChange={(e) => setSchC(e.target.value)} className={inputCls} /></div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Tahun Kelulusan</label>
                <select value={grad} onChange={(e) => setGrad(e.target.value)} className={inputCls}>
                  <option value="">— Pilih Tahun —</option>
                  {["2025","2024","2023","2022","2021","2020"].map(y => <option key={y}>{y}</option>)}
                </select>
              </div>
              <div><label className="text-[11px] font-bold text-gray-500 block mb-1">Nilai Rata-Rata Kelulusan (0–100)</label><input type="number" min="0" max="100" step="0.1" placeholder="87.5" value={gpa} onChange={(e) => setGpa(e.target.value)} className={inputCls} /></div>
            </div>
          </div>

          <div className="pt-2 border-t border-gray-100 flex justify-end gap-2.5">
            <button type="button" onClick={() => setIsEditing(false)} className="px-4 py-2 border border-gray-200 text-gray-500 text-xs font-bold rounded-xl hover:bg-gray-50 transition-all duration-200">Batal</button>
            <button type="submit" className="px-5 py-2.5 bg-gray-900 text-white font-bold rounded-xl text-xs hover:bg-gray-800 shadow-md transition-all duration-200">Simpan Data Profil</button>
          </div>
        </form>
      )}
    </main>
  );
}
