import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserPayment extends StatefulWidget {
  final StudentRecord student;
  final Function(StudentRecord) onUpdate;
  const UserPayment({super.key, required this.student, required this.onUpdate});

  @override
  State<UserPayment> createState() => _UserPaymentState();
}

class _UserPaymentState extends State<UserPayment> {
  bool _isProcessing = false;
  String? _selectedMethod;

  void _handleRegistrationPayment() async {
    if (_selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Silakan pilih metode pembayaran terlebih dahulu!"), backgroundColor: Colors.orange),
      );
      return;
    }

    setState(() => _isProcessing = true);
    
    // Simulasi Proses Payment Gateway
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    setState(() {
      _isProcessing = false;
      widget.student.registrationPaid = true;
    });

    widget.onUpdate(widget.student);

    _showSuccessDialog("pendaftaran");
  }

  void _handleUKTPayment() async {
    if (_selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Silakan pilih metode pembayaran terlebih dahulu!"), backgroundColor: Colors.orange),
      );
      return;
    }

    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    setState(() {
      _isProcessing = false;
      widget.student.status = StudentStatus.complete; // Update overall status
    });

    widget.onUpdate(widget.student);

    _showSuccessDialog("UKT");
  }

  void _showSuccessDialog(String type) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Column(
          children: [
            const Icon(Icons.check_circle, color: Colors.teal, size: 64),
            const SizedBox(height: 16),
            Text("Pembayaran $type Berhasil!", textAlign: TextAlign.center),
          ],
        ),
        content: Text(
          type == "pendaftaran" 
            ? "Terima kasih. Bukti pembayaran Anda telah siap. Silakan unduh bukti pembayaran untuk diunggah di menu Dokumen Saya."
            : "Selamat! Pembayaran UKT Anda telah lunas. Anda kini resmi menjadi mahasiswa aktif.",
          textAlign: TextAlign.center,
        ),
        actions: [
          if (type == "pendaftaran")
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Berhasil mengunduh: BUKTI_BAYAR_PENDAFTARAN_JELAS.pdf"),
                      backgroundColor: Colors.teal,
                    ),
                  );
                },
                icon: const Icon(Icons.download),
                label: const Text("DOWNLOAD BUKTI BAYAR"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tutup", style: TextStyle(color: Colors.grey)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isPaid = widget.student.registrationPaid;
    bool isPassed = widget.student.selectionStatus == SelectionStatus.lulus;
    
    // Tagihan UKT muncul jika: sudah Lulus DAN sudah pilih Fakultas/Prodi (Her-Register)
    bool hasSelectedMajor = widget.student.faculty != null && widget.student.faculty!.isNotEmpty;
    bool showUKT = isPassed && hasSelectedMajor;

    bool isUKTPaid = widget.student.status == StudentStatus.complete;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Pembayaran & Keuangan", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Kelola pembayaran pendaftaran dan UKT Anda di sini.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          
          _buildPaymentCard(
            context,
            "Biaya Pendaftaran",
            "Rp 500.000",
            isPaid ? "Lunas" : "Belum Bayar",
            Icons.app_registration,
            isPaid ? Colors.teal : Colors.orange,
            true,
          ),
          if (showUKT) ...[
            const SizedBox(height: 16),
            _buildPaymentCard(
              context,
              "UKT / Biaya Semester 1",
              "Rp 7.500.000",
              isUKTPaid ? "Lunas" : "Menunggu Pembayaran",
              Icons.school,
              isUKTPaid ? Colors.teal : Colors.orange,
              true,
            ),
          ],
          
          const SizedBox(height: 32),
          if (!isPaid || (showUKT && !isUKTPaid)) ...[
            Text("Pilih Metode Pembayaran untuk ${!isPaid ? 'Pendaftaran' : 'UKT'}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildGatewayOptions(),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : (!isPaid ? _handleRegistrationPayment : _handleUKTPayment),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1B2A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: _isProcessing 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(isPaid ? "BAYAR UKT SEKARANG" : "BAYAR PENDAFTARAN", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
          
          if (isPaid && !showUKT) ...[
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.teal[100]!)),
              child: Row(
                children: [
                  const Icon(Icons.verified, color: Colors.teal),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      "Pembayaran Pendaftaran Terverifikasi. Tagihan UKT akan muncul secara otomatis setelah Anda dinyatakan Lulus dan melakukan Registrasi Ulang.",
                      style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showSuccessDialog("pendaftaran"),
                    icon: const Icon(Icons.download, color: Colors.teal),
                    tooltip: "Download Bukti Bayar",
                  )
                ],
              ),
            ),
          ],

          if (isUKTPaid) ...[
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.teal[100]!)),
              child: const Row(
                children: [
                  Icon(Icons.verified_user, color: Colors.teal, size: 32),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("STATUS: MAHASISWA AKTIF", style: TextStyle(color: Colors.teal, fontWeight: FontWeight.w900, fontSize: 16)),
                        Text("Seluruh kewajiban administrasi Anda telah selesai.", style: TextStyle(color: Colors.teal, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildPaymentCard(BuildContext context, String title, String amount, String status, IconData icon, Color color, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(amount, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: isActive ? Colors.black : Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  Widget _buildGatewayOptions() {
    return Row(
      children: [
        _buildGatewayItem("VA", Icons.account_balance, "va"),
        const SizedBox(width: 12),
        _buildGatewayItem("Card", Icons.credit_card, "card"),
        const SizedBox(width: 12),
        _buildGatewayItem("E-Wallet", Icons.account_balance_wallet, "wallet"),
      ],
    );
  }

  Widget _buildGatewayItem(String label, IconData icon, String id) {
    bool isSelected = _selectedMethod == id;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedMethod = id),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue[50] : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isSelected ? Colors.blue : Colors.grey[200]!, width: 2),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.blue : Colors.grey[700]),
              const SizedBox(height: 8),
              Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isSelected ? Colors.blue : Colors.black)),
            ],
          ),
        ),
      ),
    );
  }
}
