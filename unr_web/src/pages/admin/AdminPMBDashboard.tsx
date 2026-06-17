import React from "react";
import {
  Users, Target, Award, Wallet, ArrowUpRight, TrendingUp,
  BarChart, Activity
} from "lucide-react";
import { ResponsiveContainer, BarChart as ReBarChart, CartesianGrid, XAxis, YAxis, Tooltip, Bar, Cell } from "recharts";
import { StudentRecord, PMBStats } from "../../types";

export function AdminPMBDashboard({ students }: { students: StudentRecord[] }) {
  const stats: PMBStats = {
    totalApplicants: students.length,
    capacity: 500,
    passingGrade: 75.0,
    revenueProjection: students.length * 12750000 // Average total payment from example
  };

  const trackDistribution = [
    { name: "Mandiri", value: students.filter(s => s.track === "Mandiri").length, color: "#3b82f6" },
    { name: "Prestasi", value: students.filter(s => s.track === "Prestasi").length, color: "#10b981" },
    { name: "Kerjasama", value: students.filter(s => s.track === "Kerjasama").length, color: "#f59e0b" },
    { name: "Internasional", value: students.filter(s => s.track === "Internasional").length, color: "#8b5cf6" },
  ];

  const cards = [
    { label: "Total Applicants", value: stats.totalApplicants, sub: "Calon Mahasiswa", icon: Users, color: "text-blue-600", bg: "bg-blue-50" },
    { label: "Target Capacity", value: stats.capacity, sub: "Kuota Tersedia", icon: Target, color: "text-purple-600", bg: "bg-purple-50" },
    { label: "Passing Grade", value: stats.passingGrade, sub: "Standar Kelulusan", icon: Award, color: "text-amber-600", bg: "bg-amber-50" },
    { label: "Revenue Projection", value: `Rp ${(stats.revenueProjection / 1000000000).toFixed(2)}B`, sub: "Estimasi Pendapatan", icon: Wallet, color: "text-teal-600", bg: "bg-teal-50" },
  ];

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-6">
        <h1 className="text-2xl font-black text-gray-900">PMB Strategic Dashboard</h1>
        <p className="text-sm text-gray-500">Monitoring real-time capaian target penerimaan mahasiswa baru.</p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
        {cards.map((c, i) => (
          <div key={i} className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
            <div className="flex justify-between items-start mb-3">
              <div className={`p-2 rounded-xl ${c.bg} ${c.color}`}><c.icon className="w-5 h-5" /></div>
              <span className="flex items-center gap-1 text-[10px] font-bold text-teal-600 bg-teal-50 px-2 py-0.5 rounded-full">
                <ArrowUpRight className="w-3 h-3" /> 12%
              </span>
            </div>
            <p className="text-[24px] font-black text-gray-900 leading-none">{c.value}</p>
            <p className="text-[11px] font-bold text-gray-400 uppercase mt-2 tracking-wide">{c.label}</p>
            <p className="text-[10px] text-gray-400 mt-1">{c.sub}</p>
          </div>
        ))}
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div className="lg:col-span-2 bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between mb-6">
            <h3 className="text-sm font-bold text-gray-900 flex items-center gap-2">
              <BarChart className="w-4 h-4 text-blue-600" /> Distribusi Jalur Pendaftaran
            </h3>
          </div>
          <div className="h-64">
            <ResponsiveContainer width="100%" height="100%">
              <ReBarChart data={trackDistribution} margin={{ top: 0, right: 0, left: -20, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#f1f5f9" />
                <XAxis dataKey="name" fontSize={11} axisLine={false} tickLine={false} />
                <YAxis fontSize={11} axisLine={false} tickLine={false} />
                <Tooltip
                  cursor={{ fill: '#f8fafc' }}
                  contentStyle={{ borderRadius: '12px', border: 'none', boxShadow: '0 10px 15px -3px rgb(0 0 0 / 0.1)' }}
                />
                <Bar dataKey="value" radius={[6, 6, 0, 0]} barSize={40}>
                  {trackDistribution.map((entry, index) => (
                    <Cell key={`cell-${index}`} fill={entry.color} />
                  ))}
                </Bar>
              </ReBarChart>
            </ResponsiveContainer>
          </div>
        </div>

        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
          <h3 className="text-sm font-bold text-gray-900 mb-4 flex items-center gap-2">
            <Activity className="w-4 h-4 text-rose-600" /> Key Performance Indicators
          </h3>
          <div className="space-y-4">
            <div>
              <div className="flex justify-between text-[11px] mb-1.5">
                <span className="text-gray-500 font-medium">Capacity Utilization</span>
                <span className="text-gray-900 font-bold">{Math.round((stats.totalApplicants / stats.capacity) * 100)}%</span>
              </div>
              <div className="h-2 bg-gray-100 rounded-full overflow-hidden">
                <div className="h-full bg-blue-600 rounded-full" style={{ width: `${(stats.totalApplicants / stats.capacity) * 100}%` }} />
              </div>
            </div>
            <div>
              <div className="flex justify-between text-[11px] mb-1.5">
                <span className="text-gray-500 font-medium">Verified Documents</span>
                <span className="text-gray-900 font-bold">68%</span>
              </div>
              <div className="h-2 bg-gray-100 rounded-full overflow-hidden">
                <div className="h-full bg-teal-500 rounded-full" style={{ width: '68%' }} />
              </div>
            </div>
            <div className="pt-4 border-t border-gray-50">
              <div className="flex items-center gap-3 p-3 bg-amber-50 rounded-xl border border-amber-100">
                <TrendingUp className="w-8 h-8 text-amber-600" />
                <div>
                  <p className="text-[11px] font-bold text-amber-900">Yield Prediction</p>
                  <p className="text-[10px] text-amber-700">Estimasi 85% pendaftar akan melakukan daftar ulang.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
}
