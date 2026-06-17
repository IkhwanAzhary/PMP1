import React from "react";
import {
  LayoutDashboard, User, CheckCircle2, FileText, ShieldCheck,
  X, ChevronRight, MapPin, Trophy
} from "lucide-react";
import { Account } from "../../types";

export function UserSidebar({
  active,
  setActive,
  account,
  isOpen,
  onClose,
}: {
  active: string;
  setActive: (s: string) => void;
  account: Account;
  isOpen: boolean;
  onClose: () => void;
}) {
  const items = [
    { name: "Dashboard", icon: LayoutDashboard },
    { name: "Profil", icon: User },
    { name: "Jalur Seleksi", icon: MapPin },
    { name: "Pembayaran", icon: CheckCircle2 },
    { name: "Dokumen Saya", icon: FileText },
    { name: "Verifikasi", icon: ShieldCheck },
    { name: "Hasil Seleksi", icon: Trophy }
  ];

  const handleNavClick = (name: string) => {
    setActive(name);
    onClose();
  };

  const sidebarContent = (
    <div className="w-64 bg-white flex flex-col p-3 h-full overflow-y-auto">
      <div className="flex items-center justify-between mb-2 md:hidden">
        <p className="text-[10px] font-bold text-gray-400 uppercase tracking-wider">Menu Mahasiswa</p>
        <button type="button" onClick={onClose} className="text-gray-400 hover:text-gray-700 transition-colors">
          <X className="w-4 h-4" />
        </button>
      </div>

      <button
        onClick={() => handleNavClick("Profil")}
        className={`mb-4 p-3 rounded-xl flex items-center gap-2.5 text-left w-full transition-all border ${
          active === "Profil"
            ? "bg-gradient-to-r from-blue-600 to-blue-500 border-blue-500 text-white shadow-md"
            : "bg-gray-50 border-gray-100 hover:bg-gray-100"
        }`}
      >
        <div className={`w-8 h-8 rounded-lg flex items-center justify-center font-bold text-xs shrink-0 shadow-sm ${active === "Profil" ? "bg-white/20 text-white" : "bg-blue-600 text-white"}`}>
          {account.avatar}
        </div>
        <div className="min-w-0 flex-1">
          <p className={`text-xs font-bold truncate ${active === "Profil" ? "text-white" : "text-gray-900"}`}>{account.name}</p>
          <p className={`text-[9px] font-mono mt-0.5 truncate ${active === "Profil" ? "text-blue-100" : "text-gray-400"}`}>
            {account.npm ? `NPM: ${account.npm}` : `ID: ${account.tempId}`}
          </p>
        </div>
        <ChevronRight className={`w-3.5 h-3.5 shrink-0 ${active === "Profil" ? "text-blue-100" : "text-gray-400"}`} />
      </button>

      <div className="h-[1px] bg-gray-100 mb-3" />

      {items.map((i) => (
        <button
          key={i.name}
          onClick={() => handleNavClick(i.name)}
          className={`w-full flex items-center gap-2.5 text-xs font-semibold px-3 py-2.5 rounded-xl transition-all duration-200 ${
            active === i.name
              ? "bg-gradient-to-r from-blue-600 to-blue-500 text-white shadow-md"
              : "text-gray-500 hover:bg-gray-50 hover:text-gray-900"
          }`}
        >
          <i.icon className="w-4 h-4" />{i.name}
        </button>
      ))}
    </div>
  );

  return (
    <>
      <aside className="hidden md:flex w-64 bg-white border-r border-gray-100 flex-col shrink-0 shadow-sm">
        {sidebarContent}
      </aside>
      {isOpen && (
        <div className="md:hidden fixed inset-0 z-40 flex">
          <div className="fixed inset-0 bg-black/40 backdrop-blur-sm" onClick={onClose} />
          <aside className="relative z-50 flex flex-col shadow-2xl border-r border-gray-100">
            {sidebarContent}
          </aside>
        </div>
      )}
    </>
  );
}
