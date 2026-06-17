import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class AuthScreen extends StatefulWidget {
  final Function(Account) onLogin;
  final List<Account> registeredAccounts;
  const AuthScreen({super.key, required this.onLogin, required this.registeredAccounts});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isRegister = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "PORTAL ADMISI",
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Universitas Nusantara Raya",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const Text(
                  "Sistem Validasi Berkas PMB Terintegrasi",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 32),
                if (!isRegister) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "PILIH AKUN LOGIN",
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...widget.registeredAccounts.map((acc) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                      onTap: () => widget.onLogin(acc),
                      tileColor: Colors.grey[50],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFFEEEEEE)),
                      ),
                      leading: CircleAvatar(
                        backgroundColor: acc.role == 'admin' ? Colors.black : Colors.blue,
                        child: Text(acc.avatar, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      title: Text(acc.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      subtitle: Text(acc.email, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: acc.role == 'admin' ? Colors.black : Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          acc.role.toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  )),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => setState(() => isRegister = true),
                    child: const Text("Buat Akun Mahasiswa Baru", style: TextStyle(fontSize: 12)),
                  ),
                ] else ...[
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Nama Lengkap", border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.isEmpty || emailController.text.isEmpty) return;
                      final acc = Account(
                        name: nameController.text,
                        email: emailController.text,
                        role: "user",
                        tempId: "REG-${DateTime.now().millisecond}",
                        avatar: nameController.text.substring(0, 1).toUpperCase(),
                      );
                      widget.onLogin(acc);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Daftar & Masuk", style: TextStyle(color: Colors.white)),
                  ),
                  TextButton(
                    onPressed: () => setState(() => isRegister = false),
                    child: const Text("Kembali ke Login"),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
