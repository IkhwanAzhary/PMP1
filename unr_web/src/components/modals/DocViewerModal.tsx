import React from "react";
import { FileText, X, Download } from "lucide-react";
import { FileData } from "../../types";

export function DocViewerModal({
  docTitle,
  fileData,
  onClose,
}: {
  docTitle: string;
  fileData: FileData | null | undefined;
  onClose: () => void;
}) {
  const handleDownload = () => {
    if (!fileData) return;
    const a = document.createElement("a");
    a.href = fileData.url;
    a.download = fileData.name;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
  };

  return (
    <div
      className="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50 p-6"
      onClick={onClose}
    >
      <div
        className="bg-white rounded-2xl shadow-2xl w-full max-w-lg p-6"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-start justify-between mb-4">
          <div>
            <h3 className="text-sm font-bold text-gray-900">{docTitle}</h3>
            {fileData && (
              <p className="text-[10px] text-gray-400 font-mono mt-0.5 truncate max-w-xs">{fileData.name}</p>
            )}
          </div>
          <button type="button" onClick={onClose} className="text-gray-400 hover:text-gray-700 transition-colors">
            <X className="w-5 h-5" />
          </button>
        </div>

        <div className="mb-4 rounded-xl overflow-hidden border border-gray-100 bg-gray-50">
          {fileData ? (
            fileData.type.startsWith("image/") ? (
              <img src={fileData.url} className="w-full rounded-lg" alt={fileData.name} />
            ) : fileData.type === "application/pdf" ? (
              <iframe src={fileData.url} className="w-full h-96 rounded-lg" title={fileData.name} />
            ) : (
              <div className="flex flex-col items-center justify-center h-36 gap-2">
                <FileText className="w-10 h-10 text-gray-300" />
                <p className="text-[11px] font-mono text-gray-500">{fileData.name}</p>
              </div>
            )
          ) : (
            <div className="flex flex-col items-center justify-center h-36 gap-2">
              <FileText className="w-10 h-10 text-gray-300" />
              <p className="text-[11px] text-gray-400">Berkas belum diunggah</p>
            </div>
          )}
        </div>

        <div className="flex gap-2">
          {fileData && (
            <button
              type="button"
              onClick={handleDownload}
              className="flex-1 flex items-center justify-center gap-1.5 py-2 bg-gray-900 hover:bg-gray-800 text-white rounded-xl text-xs font-bold transition-all duration-200 shadow-md"
            >
              <Download className="w-3.5 h-3.5" /> Unduh File
            </button>
          )}
          <button
            type="button"
            onClick={onClose}
            className="flex-1 py-2 border border-gray-200 text-gray-500 hover:bg-gray-50 rounded-xl text-xs font-bold transition-all duration-200"
          >
            Tutup
          </button>
        </div>
      </div>
    </div>
  );
}
