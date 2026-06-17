import React from "react";
import { LogOut, Menu } from "lucide-react";
import { Account } from "../../types";

export function TopBar({
  account,
  onLogout,
  onToggleSidebar,
}: {
  account: Account;
  onLogout: () => void;
  onToggleSidebar: () => void;
}) {
  return (
    <header className="h-14 bg-[#0d1b2a] text-white flex items-center justify-between px-6 shrink-0 z-20 shadow-md border-b border-white/10">
      <div className="flex items-center gap-3">
        <button
          type="button"
          onClick={onToggleSidebar}
          className="md:hidden p-1.5 rounded-lg hover:bg-white/10 transition-colors mr-1"
          aria-label="Toggle sidebar"
        >
          <Menu className="w-4 h-4" />
        </button>
        <div className="bg-amber-400 text-slate-900 px-2.5 py-1 rounded-lg font-black text-xs tracking-wider">UNR</div>
        <span className="font-bold text-[14px] tracking-wide text-gray-100 hidden sm:block">Universitas Nusantara Raya</span>
      </div>
      <div className="flex items-center gap-4">
        <span className="text-[12px] font-medium text-gray-300 hidden sm:block">{account.name}</span>
        <div className="h-4 w-[1px] bg-white/20" />
        <button
          onClick={onLogout}
          className="flex items-center gap-1.5 bg-white/10 hover:bg-red-600/20 hover:text-red-300 transition-colors px-2.5 py-1.5 rounded-lg text-xs font-semibold text-gray-200"
        >
          <LogOut className="w-3.5 h-3.5" /> Keluar
        </button>
      </div>
    </header>
  );
}
