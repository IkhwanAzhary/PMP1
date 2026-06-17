import React, { useState } from "react";
import { FileText, Eye, ChevronDown } from "lucide-react";
import { StudentRecord, DocStatus, FileData } from "../../types";
import { DOC_TYPES, sdCfg, avatarColors } from "../../constants";
import { DocViewerModal } from "../../components/modals/DocViewerModal";

export function AdminDocuments({
  students,
  docStatuses,
  onVerifyDoc,
  triggerLog,
  fileStore,
}: {
  students: StudentRecord[];
  docStatuses: Record<string, Record<string, DocStatus>>;
  onVerifyDoc: (sid: string, did: string, s: DocStatus) => void;
  triggerLog: (msg: string, type: "success" | "warning" | "info") => void;
  fileStore: Record<string, Record<string, FileData>>;
}) {
  const [selSid, setSelSid] = useState(students[0]?.tempId ?? "");
  const [activeDid, setActiveDid] = useState<string | null>(null);
  const [viewingDocId, setViewingDocId] = useState<string | null>(null);

  const selStudent = students.find(s => s.tempId === selSid);
  const currentDocs = docStatuses[selSid] ?? {};

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="flex flex-col md:flex-row gap-5 min-h-0">
        <div className="w-full md:w-72 bg-white border border-gray-100 shadow-sm rounded-2xl p-4 shrink-0 flex flex-col">
          <h3 className="text-xs font-bold text-gray-400 uppercase mb-3 tracking-wider">Antrean Dokumen Masuk</h3>
          <div className="flex flex-col gap-1.5 overflow-auto flex-1">
            {students.map((st) => {
              const isSel = st.tempId === selSid;
              return (
                <button
                  key={st.tempId}
                  onClick={() => { setSelSid(st.tempId); setActiveDid(null); }}
                  className={`w-full p-3 rounded-xl border text-left transition-all ${isSel ? "border-gray-900 bg-gray-900 text-white shadow-md" : "border-gray-100 bg-white hover:bg-gray-50"}`}
                >
                  <div className="flex justify-between items-start">
                    <p className="text-xs font-bold truncate max-w-[150px]">{st.name}</p>
                    <span className={`text-[9px] font-mono px-1 rounded ${isSel ? "bg-white/20 text-white" : "bg-gray-100 text-gray-500"}`}>
                      {st.npm ? "Mahasiswa" : "Calon"}
                    </span>
                  </div>
                  <p className={`text-[10px] mt-1 ${isSel ? "text-gray-300" : "text-gray-400"}`}>ID: {st.tempId}</p>
                  <div className="mt-2 flex justify-between items-center text-[11px]">
                    <span className={isSel ? "text-blue-200" : "text-gray-500"}>{st.faculty}</span>
                    <span className="font-bold text-teal-500">{st.docsUploaded} / 7 Berkas</span>
                  </div>
                </button>
              );
            })}
          </div>
        </div>

        <div className="flex-1 flex flex-col gap-4">
          {selStudent ? (
            <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-5">
              <div className="border-b border-gray-100 pb-3 mb-4">
                <h2 className="text-base font-bold text-gray-900">Verifikator Kelayakan Berkas Digital</h2>
                <p className="text-xs text-gray-400 mt-0.5">Nama Pendaftar: <span className="font-bold text-gray-700">{selStudent.name}</span> ({selStudent.tempId})</p>
                {selStudent.npm && <p className="text-xs text-teal-600 font-bold mt-1">✓ Akun Terverifikasi. NPM Terbit: {selStudent.npm}</p>}
              </div>

              <div className="flex flex-col gap-2">
                {DOC_TYPES.map((type) => {
                  const status = currentDocs[type.id] ?? "missing";
                  const cfg = sdCfg[status];
                  const isAct = activeDid === type.id;
                  const userFile = fileStore[selSid]?.[type.id];

                  return (
                    <div key={type.id} className={`border rounded-xl transition-all ${isAct ? "border-gray-400 bg-slate-50/50" : "border-gray-100 bg-white"}`}>
                      <div className="p-3 flex items-center justify-between cursor-pointer select-none" onClick={() => setActiveDid(isAct ? null : type.id)}>
                        <div className="flex items-center gap-3">
                          <FileText className={`w-4 h-4 ${cfg.text}`} />
                          <div>
                            <p className="text-xs font-bold text-gray-800">{type.title}</p>
                            <p className="text-[10px] text-gray-400">{type.category} · Ketentuan: {type.formats}</p>
                          </div>
                        </div>
                        <div className="flex items-center gap-2">
                          <span className={`text-[9px] font-bold border px-2 py-0.5 rounded-full ${cfg.badge}`}>{cfg.label}</span>
                          <ChevronDown className="w-3.5 h-3.5 text-gray-400" />
                        </div>
                      </div>

                      {isAct && (
                        <div className="px-3 pb-3 pt-1 border-t border-gray-100 grid grid-cols-1 sm:grid-cols-2 gap-4">
                          <div className="bg-white border border-gray-200 rounded-xl p-3 flex flex-col justify-between min-h-36 shadow-inner">
                            <div className="flex items-start gap-2 mb-2">
                              <div className="w-7 h-7 bg-blue-50 text-blue-600 rounded-lg flex items-center justify-center shrink-0"><Eye className="w-4 h-4" /></div>
                              <div className="min-w-0">
                                <p className="text-[11px] font-bold text-gray-800 truncate">{type.title}</p>
                                <p className="text-[10px] font-mono text-gray-400 mt-0.5 truncate">{userFile ? userFile.name : `${type.id.toUpperCase()}_PREVIEW_FILE.PDF`}</p>
                                <p className="text-[11px] text-gray-500 mt-1 bg-gray-50 p-1.5 rounded border border-gray-100">Status: <span className="font-bold text-gray-700">{cfg.label}</span></p>
                              </div>
                            </div>
                            {userFile ? (
                              <button
                                onClick={() => setViewingDocId(type.id)}
                                className="w-full flex items-center justify-center gap-1 py-1.5 text-[11px] bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-semibold transition-all duration-200"
                              >
                                <Eye className="w-3.5 h-3.5" /> Pratinjau File User
                              </button>
                            ) : (
                              <div className="w-full flex items-center justify-center gap-1 py-1.5 text-[11px] bg-gray-100 text-gray-400 rounded-lg border border-gray-200 italic">
                                Belum ada file diunggah
                              </div>
                            )}
                          </div>

                          <div className="flex flex-col justify-between py-1">
                            <p className="text-[11px] text-gray-500 leading-relaxed">Periksa ketajaman tulisan dan keaslian cap universitas/instansi asal. Jika dokumen blur atau salah unggah, klik tombol minta re-upload.</p>
                            <div className="flex gap-2">
                              <button
                                onClick={() => { onVerifyDoc(selSid, type.id, "verified"); triggerLog(`Admin menyetujui berkas "${type.title}" milik ${selStudent.name} sebagai VALID.`, "success"); }}
                                className="flex-1 py-2 bg-teal-600 hover:bg-teal-700 text-white rounded-xl text-xs font-bold transition-all duration-200 shadow-sm"
                              >
                                Setujui Valid
                              </button>
                              <button
                                onClick={() => { onVerifyDoc(selSid, type.id, "rejected"); triggerLog(`Admin MENOLAK berkas "${type.title}" milik ${selStudent.name} (Meminta Re-upload).`, "warning"); }}
                                className="flex-1 py-2 bg-rose-50 hover:bg-rose-100 text-rose-600 border border-rose-100 rounded-xl text-xs font-bold transition-all duration-200"
                              >
                                Minta Re-upload
                              </button>
                            </div>
                          </div>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </div>
          ) : (
            <p className="text-gray-400 text-xs italic">Tidak ada pendaftar aktif.</p>
          )}
        </div>
      </div>

      {viewingDocId && (
        <DocViewerModal
          docTitle={DOC_TYPES.find(d => d.id === viewingDocId)?.title ?? viewingDocId}
          fileData={fileStore[selSid]?.[viewingDocId]}
          onClose={() => setViewingDocId(null)}
        />
      )}
    </main>
  );
}
