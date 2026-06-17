import React from "react";
import {
  LayoutDashboard, ClipboardList, FileText, ShieldCheck, X,
  Target, GraduationCap, BarChart3
} from "lucide-react";

export function AdminSidebar({
  active,
  setActive,
  isOpen,
  onClose,
}: {
  active: string;
  setActive: (s: string) => void;
  isOpen: boolean;
  onClose: () => void;
}) {
  const items = [
    { name: "Overview", icon: LayoutDashboard },
    { name: "Dashboard PMB", icon: BarChart3 },
    { name: "Students List", icon: ClipboardList },
    { name: "Documents Verification", icon: FileText },
    { name: "Seleksi", icon: Target },
    { name: "Ranking", icon: GraduationCap },
    { name: "BAAK Portal Log", icon: ShieldCheck }
  ];

  const handleNavClick = (name: string) => {
    setActive(name);
    onClose();
  };

  const sidebarContent = (
    <div className="w-64 bg-white flex flex-col p-3 h-full overflow-y-auto">
      <div className="flex items-center justify-between px-3 py-2.5 mb-2">
        <p className="text-[10px] font-bold text-gray-400 uppercase tracking-wider">Navigasi Admin BAAK</p>
        <button type="button" onClick={onClose} className="md:hidden text-gray-400 hover:text-gray-700 transition-colors">
          <X className="w-4 h-4" />
        </button>
      </div>
      {items.map((i) => (
        <button
          key={i.name}
          onClick={() => handleNavClick(i.name)}
          className={`w-full flex items-center gap-2.5 text-xs font-semibold px-3 py-2.5 rounded-xl transition-all ${
            active === i.name
              ? "bg-gradient-to-r from-gray-900 to-gray-700 text-white shadow-md border-l-2 border-amber-400"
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
