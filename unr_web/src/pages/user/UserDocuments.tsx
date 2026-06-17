import React, { useState } from "react";
import { FileText, Eye } from "lucide-react";
import { Account, DocStatus, FileData } from "../../types";
import { DOC_TYPES, sdCfg } from "../../constants";
import { DocViewerModal } from "../../components/modals/DocViewerModal";

export function UserDocuments({
  account,
  myDocs,
  onUserUpload,
  fileStore,
  setFileStore,
}: {
  account: Account;
  myDocs: Record<string, DocStatus>;
  onUserUpload: (did: string, s: DocStatus, fileData: FileData) => void;
  fileStore: Record<string, Record<string, FileData>>;
  setFileStore: React.Dispatch<React.SetStateAction<Record<string, Record<string, FileData>>>>;
}) {
  const [viewingId, setViewingId] = useState<string | null>(null);

  const sid = account.tempId;
  const userFiles = fileStore[sid] ?? {};

  const handleFileChange = (did: string, e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) {
      const url = URL.createObjectURL(file);
      const fileData = { name: file.name, url, type: file.type };
      setFileStore(prev => ({
        ...prev,
        [sid]: { ...(prev[sid] ?? {}), [did]: fileData }
      }));
      onUserUpload(did, "uploaded", fileData);
    }
  };

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-5">
        <h1 className="text-[26px] font-black text-gray-900">Dokumen Pendaftaran</h1>
        <p className="text-gray-500 text-xs mt-1">Unggah berkas kelengkapan syarat registrasi. File yang baru masuk akan ditinjau manual oleh Admin BAAK.</p>
      </div>

      <div className="flex flex-col gap-3 max-w-4xl">
        {DOC_TYPES.map((doc) => {
          const status = myDocs[doc.id] ?? "missing";
          const cfg = sdCfg[status];
          const fileData = userFiles[doc.id];

          return (
            <div key={doc.id} className={`bg-white rounded-xl border p-4 shadow-sm transition-all ${status === "rejected" ? "border-rose-200" : "border-gray-100"}`}>
              <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-4">
                <div className="flex items-start gap-3">
                  <div className={`w-9 h-9 rounded-xl flex items-center justify-center shrink-0 ${cfg.cell}`}><FileText className="w-4 h-4" /></div>
                  <div>
                    <div className="flex items-center gap-2 flex-wrap">
                      <h4 className="text-xs font-bold text-gray-900">{doc.title}</h4>
                      <span className={`text-[9px] font-extrabold px-2 py-0.5 rounded-full border ${cfg.badge}`}>{cfg.label}</span>
                    </div>
                    <p className="text-[10px] text-gray-400 mt-0.5">{doc.category} · Format Berkas: {doc.formats}</p>

                    {fileData && (
                      <p className="text-[11px] text-blue-600 font-medium mt-1">📄 Terpilih: {fileData.name}</p>
                    )}
                    {status === "uploaded" && (
                      <p className="text-[10px] text-amber-600 bg-amber-50 px-2 py-0.5 rounded mt-1.5 inline-block">⏳ Menunggu antrean validasi petugas admin...</p>
                    )}
                  </div>
                </div>

                <div className="flex items-center gap-2 text-xs font-semibold flex-wrap">
                  {status !== "missing" && (
                    <button
                      type="button"
                      onClick={() => setViewingId(doc.id)}
                      className="px-3 py-1.5 border border-gray-200 text-gray-600 bg-white rounded-lg hover:bg-gray-50 flex items-center gap-1 transition-all duration-200"
                    >
                      <Eye className="w-3.5 h-3.5" /> Lihat
                    </button>
                  )}

                  {(status === "missing" || status === "rejected") && (
                    <label className="px-3 py-1.5 bg-gray-900 text-white rounded-lg hover:bg-gray-800 cursor-pointer text-center transition-all duration-200 shadow-sm">
                      {status === "rejected" ? "Re-upload File" : "Upload File"}
                      <input type="file" className="hidden" onChange={(e) => handleFileChange(doc.id, e)} accept=".pdf,.jpg,.png,.jpeg" />
                    </label>
                  )}
                </div>
              </div>
            </div>
          );
        })}
      </div>

      {viewingId && (
        <DocViewerModal
          docTitle={DOC_TYPES.find(d => d.id === viewingId)?.title ?? viewingId}
          fileData={userFiles[viewingId]}
          onClose={() => setViewingId(null)}
        />
      )}
    </main>
  );
}
