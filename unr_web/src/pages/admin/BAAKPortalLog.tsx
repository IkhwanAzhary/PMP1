import React from "react";
import { Circle } from "lucide-react";
import { AuditLog } from "../../types";

export function BAAKPortalLog({ logs }: { logs: AuditLog[] }) {
  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-4">
        <h1 className="text-[24px] font-black text-gray-900">Portal Log Audit BAAK</h1>
        <p className="text-xs text-gray-400 mt-0.5">Semua aktivitas persetujuan, penolakan, dan penerbitan NPM di ekosistem Universitas Nusantara Raya dicatat di sini.</p>
      </div>

      <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-5 max-w-3xl">
        <div className="flex items-center justify-between mb-4 pb-2 border-b border-gray-100">
          <span className="text-xs font-bold text-gray-400 uppercase">Aktivitas Server Log Real-time</span>
          <span className="flex items-center gap-1 text-[10px] bg-teal-50 text-teal-700 border border-teal-100 px-2 py-0.5 rounded-full font-bold animate-pulse">Live Feed</span>
        </div>
        <div className="flex flex-col gap-2.5">
          {logs.map((l, idx) => (
            <div key={idx} className="flex items-start gap-3 p-3 bg-gray-50 rounded-xl border border-gray-100 text-xs">
              <div className="w-6 h-6 rounded bg-white border flex items-center justify-center shrink-0 text-gray-400">
                <Circle className="w-1.5 h-1.5 fill-gray-400 stroke-none" />
              </div>
              <div className="flex-1">
                <p className="text-gray-800 font-medium leading-relaxed">{l.message}</p>
                <p className="text-[10px] text-gray-400 mt-0.5 font-mono">{l.timestamp}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </main>
  );
}
