import React from "react";
import {
  ClipboardList, CheckCircle2, Clock, AlertTriangle
} from "lucide-react";
import { ResponsiveContainer, AreaChart, CartesianGrid, XAxis, YAxis, Tooltip, Area } from "recharts";
import { StudentRecord } from "../../types";
import { facultyOptions } from "../../constants";

export function AdminOverview({ students }: { students: StudentRecord[] }) {
  const chData = [
    { name: "11 Jun", Pendaftar: 12, Selesai: 4 }, { name: "12 Jun", Pendaftar: 19, Selesai: 8 },
    { name: "13 Jun", Pendaftar: 15, Selesai: 9 }, { name: "14 Jun", Pendaftar: 27, Selesai: 14 },
    { name: "15 Jun", Pendaftar: 32, Selesai: 21 }, { name: "16 Jun", Pendaftar: 40, Selesai: 28 }
  ];

  const statCards = [
    { l: "Total Registrasi", v: students.length, desc: "Pendaftar terdata", icon: ClipboardList, bg: "bg-gradient-to-br from-gray-900 to-gray-700 text-white" },
    { l: "NPM Terbit (Verified 100%)", v: students.filter(s => s.status === "Complete").length, desc: "Resmi jadi Mahasiswa", icon: CheckCircle2, bg: "bg-gradient-to-br from-teal-500 to-teal-600 text-white" },
    { l: "Perlu Peninjauan", v: students.filter(s => s.status === "Pending").length, desc: "Menunggu BAAK", icon: Clock, bg: "bg-gradient-to-br from-amber-400 to-amber-500 text-white" },
    { l: "Belum Lengkap", v: students.filter(s => s.status === "Incomplete").length, desc: "Kekurangan Berkas", icon: AlertTriangle, bg: "bg-gradient-to-br from-rose-500 to-rose-600 text-white" }
  ];

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="flex items-center justify-between mb-5">
        <div>
          <h1 className="text-[24px] font-black text-gray-900 tracking-tight">Overview Dashboard</h1>
          <p className="text-gray-500 text-[12px] mt-0.5">Sistem monitoring Universitas Nusantara Raya.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-5">
        {statCards.map((k, idx) => (
          <div key={idx} className={`p-4 rounded-2xl border border-white/10 shadow-sm flex flex-col justify-between ${k.bg}`}>
            <div className="flex items-center justify-between mb-2">
              <span className="text-[11px] font-bold uppercase text-white/70">{k.l}</span>
              <k.icon className="w-4 h-4 text-white/50" />
            </div>
            <div>
              <p className="text-[28px] font-black leading-none">{k.v}</p>
              <p className="text-[10px] text-white/60 mt-1">{k.desc}</p>
            </div>
          </div>
        ))}
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="md:col-span-2 bg-white border border-gray-100 shadow-sm rounded-2xl p-5">
          <h3 className="text-xs font-bold text-gray-900 mb-4">Grafik Laju Admisi Harian</h3>
          <div className="w-full h-52">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={chData} margin={{ top: 5, right: 5, left: -25, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#f1f5f9" />
                <XAxis dataKey="name" fontSize={11} stroke="#94a3b8" />
                <YAxis fontSize={11} stroke="#94a3b8" />
                <Tooltip />
                <Area type="monotone" dataKey="Pendaftar" stroke="#2563eb" fill="#dbeafe" strokeWidth={2} />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>
        <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-5">
          <h3 className="text-xs font-bold text-gray-900 mb-3">Distribusi 7 Fakultas</h3>
          <div className="flex flex-col gap-2">
            {facultyOptions.map((f) => {
              const count = students.filter(s => s.faculty === f).length;
              return (
                <div key={f} className="text-xs flex justify-between py-1 border-b border-gray-50">
                  <span className="text-gray-500">{f}</span>
                  <span className="font-bold text-gray-900">{count} Orang</span>
                </div>
              );
            })}
          </div>
        </div>
      </div>
    </main>
  );
}
