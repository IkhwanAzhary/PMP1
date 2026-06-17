import React, { useState } from "react";
import { CheckCircle2, Download, CheckCheck } from "lucide-react";
import { Account, RegistrationData, FileData } from "../../types";
import { inputCls } from "../../constants";

const TAGIHAN = [
  { id: "reg",   label: "Biaya Pendaftaran & Administrasi", amount: 500000,   note: "Dibayar sekali saat registrasi awal" },
  { id: "ukt",   label: "Uang Kuliah Tunggal (UKT) Semester 1", amount: 8000000, note: "Sesuai kelompok UKT yang ditetapkan" },
  { id: "mat",   label: "Biaya Matrikulasi & Orientasi", amount: 1500000, note: "Termasuk kegiatan PKKMB" },
  { id: "jas",   label: "Biaya Jas Almamater & Atribut", amount: 750000,   note: "Jas almamater, topi, pin, buku panduan" },
  { id: "spp",   label: "Sumbangan Pengembangan Pendidikan (SPP)", amount: 2000000, note: "Dibayar sekali saat masuk" },
];

const TOTAL_TAGIHAN = TAGIHAN.reduce((s, t) => s + t.amount, 0);

function formatRp(n: number) {
  return "Rp " + n.toLocaleString("id-ID");
}

export function PaymentPage({
  account,
  registration,
  onPaymentComplete,
}: {
  account: Account;
  registration?: RegistrationData;
  onPaymentComplete: (receiptBlob: FileData) => void;
}) {
  const [step, setStep] = useState<"tagihan" | "konfirmasi" | "sukses">("tagihan");
  const [transferName, setTransferName] = useState(registration?.fullName ?? account.name);
  const [transferDate, setTransferDate] = useState(new Date().toISOString().slice(0, 10));
  const [refNumber, setRefNumber] = useState("");
  const [receiptUrl, setReceiptUrl] = useState<string | null>(null);

  const generateAndDownloadReceipt = () => {
    const now = new Date().toLocaleString("id-ID");
    const ref = refNumber || "TRF" + Date.now().toString().slice(-8);
    const receiptText = `
╔══════════════════════════════════════════════════════════╗
║         BUKTI PEMBAYARAN REGISTRASI MAHASISWA BARU       ║
║              Universitas Nusantara Raya (UNR)            ║
╚══════════════════════════════════════════════════════════╝

  Tanggal Cetak : ${now}
  No. Referensi : ${ref}

  ─────────────── DATA MAHASISWA ───────────────
  Nama Lengkap  : ${registration?.fullName ?? account.name}
  ID Pendaftaran: ${account.tempId}
  Fakultas      : ${registration?.faculty ?? account.faculty ?? "—"}
  Program Studi : ${registration?.major ?? "—"}
  Gelombang     : ${registration?.intake ?? "—"}

  ─────────────── DETAIL TAGIHAN ───────────────
${TAGIHAN.map(t => `  ${t.label.padEnd(42)} ${formatRp(t.amount)}`).join("\n")}
  ──────────────────────────────────────────────
  TOTAL PEMBAYARAN                               ${formatRp(TOTAL_TAGIHAN)}

  ─────────────── DETAIL TRANSFER ─────────────
  Metode        : Transfer Bank BCA
  Rek. Tujuan   : 1234-5678-90
  Atas Nama     : Universitas Nusantara Raya
  Nama Pengirim : ${transferName}
  Tanggal Bayar : ${transferDate}
  No. Referensi : ${ref}

  ══════════════════════════════════════════════
  Dokumen ini merupakan bukti pembayaran sah
  yang diterbitkan oleh sistem UNR secara otomatis.
  Simpan dokumen ini untuk keperluan administrasi.
  ══════════════════════════════════════════════
`.trim();

    const blob = new Blob([receiptText], { type: "text/plain;charset=utf-8" });
    const url  = URL.createObjectURL(blob);
    setReceiptUrl(url);

    const a = document.createElement("a");
    a.href = url;
    a.download = `Bukti_Pembayaran_${account.tempId}.txt`;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);

    const fileData = { name: `Bukti_Pembayaran_${account.tempId}.txt`, url, type: "text/plain" };
    onPaymentComplete(fileData);
    setStep("sukses");
  };

  if (step === "sukses") {
    return (
      <main className="flex-1 p-6 overflow-auto bg-slate-50 flex items-center justify-center">
        <div className="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 max-w-md w-full text-center">
          <div className="w-16 h-16 bg-teal-100 rounded-full flex items-center justify-center mx-auto mb-4">
            <CheckCircle2 className="w-8 h-8 text-teal-600" />
          </div>
          <h2 className="text-xl font-black text-gray-900 mb-2">Pembayaran Dikonfirmasi!</h2>
          <p className="text-xs text-gray-500 leading-relaxed mb-1">Bukti pembayaran telah diunduh ke perangkat Anda dan otomatis diunggah ke dokumen pendaftaran Anda.</p>
          <div className="mt-4 bg-teal-50 border border-teal-100 rounded-xl p-3 text-left">
            <p className="text-[10px] font-bold text-teal-600 uppercase mb-1">Langkah Selanjutnya</p>
            <p className="text-xs text-teal-800">Pergi ke menu <strong>Dokumen Saya</strong> dan pastikan bukti pembayaran sudah terunggah. Admin akan memverifikasinya segera.</p>
          </div>
          {receiptUrl && (
            <button
              onClick={() => {
                const a = document.createElement("a");
                a.href = receiptUrl;
                a.download = `Bukti_Pembayaran_${account.tempId}.txt`;
                document.body.appendChild(a); a.click(); document.body.removeChild(a);
              }}
              className="mt-4 w-full flex items-center justify-center gap-2 py-2.5 bg-gray-900 hover:bg-gray-800 text-white rounded-xl text-xs font-bold transition-all"
            >
              <Download className="w-4 h-4" /> Unduh Ulang Bukti Pembayaran
            </button>
          )}
          <button
            onClick={() => setStep("tagihan")}
            className="mt-2 w-full py-2 border border-gray-200 text-gray-500 text-xs font-semibold rounded-xl hover:bg-gray-50 transition-all"
          >
            Kembali ke Tagihan
          </button>
        </div>
      </main>
    );
  }

  return (
    <main className="flex-1 p-6 overflow-auto bg-slate-50">
      <div className="mb-5">
        <h1 className="text-[24px] font-black text-gray-900">Portal Pembayaran Mahasiswa</h1>
        <p className="text-xs text-gray-400 mt-0.5">Selesaikan pembayaran untuk melanjutkan proses pendaftaran. Semua tagihan wajib dilunasi.</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-5 max-w-5xl">
        <div className="lg:col-span-2 flex flex-col gap-4">
          <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-5">
            <h2 className="text-sm font-bold text-gray-900 mb-4 flex items-center gap-2">
              <span className="w-5 h-5 bg-gray-900 text-white rounded flex items-center justify-center text-[10px] font-black">1</span>
              Rincian Tagihan Pendaftaran
            </h2>
            <div className="flex flex-col divide-y divide-gray-50">
              {TAGIHAN.map((t) => (
                <div key={t.id} className="flex items-center justify-between py-3 gap-3">
                  <div className="flex-1 min-w-0">
                    <p className="text-xs font-bold text-gray-800">{t.label}</p>
                    <p className="text-[10px] text-gray-400 mt-0.5">{t.note}</p>
                  </div>
                  <p className="text-sm font-black text-gray-900 shrink-0">{formatRp(t.amount)}</p>
                </div>
              ))}
            </div>
            <div className="mt-3 pt-3 border-t-2 border-gray-900 flex items-center justify-between">
              <span className="text-sm font-black text-gray-900 uppercase">Total Pembayaran</span>
              <span className="text-xl font-black text-gray-900">{formatRp(TOTAL_TAGIHAN)}</span>
            </div>
          </div>

          <div className="bg-white border border-gray-100 shadow-sm rounded-2xl p-5">
            <h2 className="text-sm font-bold text-gray-900 mb-4 flex items-center gap-2">
              <span className="w-5 h-5 bg-gray-900 text-white rounded flex items-center justify-center text-[10px] font-black">2</span>
              Konfirmasi Data Transfer
            </h2>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Nama Pengirim Transfer</label>
                <input type="text" value={transferName} onChange={(e) => setTransferName(e.target.value)} className={inputCls} placeholder="Nama sesuai rekening BCA" />
              </div>
              <div>
                <label className="text-[11px] font-bold text-gray-500 block mb-1">Tanggal Transfer</label>
                <input type="date" value={transferDate} onChange={(e) => setTransferDate(e.target.value)} className={inputCls} />
              </div>
              <div className="sm:col-span-2">
                <label className="text-[11px] font-bold text-gray-500 block mb-1">No. Referensi / Kode Transaksi BCA (Opsional)</label>
                <input type="text" value={refNumber} onChange={(e) => setRefNumber(e.target.value)} className={inputCls} placeholder="Contoh: 123456789012" />
              </div>
            </div>
            <button
              onClick={generateAndDownloadReceipt}
              disabled={!transferName || !transferDate}
              className="mt-4 w-full py-3 bg-teal-600 hover:bg-teal-700 disabled:opacity-40 disabled:cursor-not-allowed text-white font-black text-xs rounded-xl transition-all shadow-md shadow-teal-100 flex items-center justify-center gap-2"
            >
              <CheckCheck className="w-4 h-4" />
              Konfirmasi Bayar & Unduh Bukti Pembayaran
            </button>
          </div>
        </div>

        <div className="flex flex-col gap-4">
          <div className="bg-[#0d1b2a] text-white rounded-2xl p-5 shadow-lg">
            <p className="text-[10px] font-bold text-blue-300 uppercase tracking-wider mb-3">Rekening Tujuan Pembayaran</p>
            <div className="flex items-center gap-3 mb-4">
              <div className="w-12 h-12 bg-blue-600 rounded-xl flex items-center justify-center font-black text-white text-lg shrink-0">BCA</div>
              <div>
                <p className="font-black text-xl text-white tracking-wider">1234-5678-90</p>
                <p className="text-xs text-blue-200 mt-0.5">Bank Central Asia (BCA)</p>
              </div>
            </div>
            <div className="bg-white/10 rounded-xl p-3 mb-3">
              <p className="text-[10px] text-blue-300 uppercase font-bold mb-1">Atas Nama</p>
              <p className="text-sm font-bold text-white">Universitas Nusantara Raya</p>
            </div>
            <div className="bg-white/10 rounded-xl p-3">
              <p className="text-[10px] text-blue-300 uppercase font-bold mb-1">Berita Transfer</p>
              <p className="text-xs font-mono text-amber-300 font-bold">PMB-{account.tempId}</p>
              <p className="text-[10px] text-gray-400 mt-1">Wajib dicantumkan sebagai berita transfer</p>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
}
