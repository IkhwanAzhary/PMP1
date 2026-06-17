import 'package:flutter/material.dart';
import 'models/app_models.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/admin/admin_shell.dart';
import 'screens/user/user_shell.dart';

void main() {
  runApp(const UNRAdmissionApp());
}

class UNRAdmissionApp extends StatelessWidget {
  const UNRAdmissionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNR Admission System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D1B2A),
          primary: const Color(0xFF0D1B2A),
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const MainRouter(),
    );
  }
}

class MainRouter extends StatefulWidget {
  const MainRouter({super.key});

  @override
  State<MainRouter> createState() => _MainRouterState();
}

class _MainRouterState extends State<MainRouter> {
  Account? currentAccount;
  
  // Accounts for Login Screen
  List<Account> accounts = [
    Account(name: "BAAK Admin System", email: "baak@univ.ac.id", role: "admin", tempId: "ADM-01", avatar: "ADM"),
    Account(name: "Rian Hidayat", email: "rian@gmail.com", role: "user", tempId: "REG-24081", faculty: "Engineering", avatar: "RH"),
    Account(name: "Siti Aminah", email: "siti@gmail.com", role: "user", tempId: "REG-24082", faculty: "Medicine", npm: "UNR-2026-00842", avatar: "SA"),
    Account(name: "Budi Utomo", email: "budi@gmail.com", role: "user", tempId: "REG-24083", faculty: "Economy", avatar: "BU"),
  ];

  // App State Data
  List<StudentRecord> students = [
    StudentRecord(
      tempId: "REG-24081",
      name: "Rian Hidayat",
      email: "rian@gmail.com",
      phone: "081299887711",
      faculty: "Engineering",
      program: "Teknik Informatika",
      registeredAt: "11 Jun 2024",
      avatar: "RH",
      track: AdmissionTrack.mandiri,
      trackLocked: true,
      registrationPaid: true,
      scores: StudentScores(exam: 80, report: 85, achievement: 70, finalScore: 80.5),
    ),
    StudentRecord(
      tempId: "REG-24082",
      npm: "UNR-2026-00842",
      name: "Siti Aminah",
      email: "siti@gmail.com",
      phone: "085711223344",
      faculty: "Medicine",
      program: "Farmasi",
      registeredAt: "12 Jun 2024",
      status: StudentStatus.complete,
      avatar: "SA",
      track: AdmissionTrack.prestasi,
      trackLocked: true,
      registrationPaid: true,
      selectionStatus: SelectionStatus.lulus,
      scores: StudentScores(exam: 0, report: 100, achievement: 100, finalScore: 48.1),
    ),
    StudentRecord(
      tempId: "REG-24083",
      name: "Budi Utomo",
      email: "budi@gmail.com",
      phone: "081900221133",
      faculty: "Economy",
      program: "Akuntansi",
      registeredAt: "14 Jun 2024",
      status: StudentStatus.incomplete,
      avatar: "BU",
      track: AdmissionTrack.mandiri,
      trackLocked: true,
      registrationPaid: true,
      scores: StudentScores(exam: 60, report: 50, achievement: 0, finalScore: 55.9),
    ),
  ];

  void _handleLogin(Account account) {
    setState(() {
      currentAccount = account;
      
      // Add to accounts list if not already there (for newly registered users)
      bool accountExists = accounts.any((a) => a.tempId == account.tempId);
      if (!accountExists) {
        accounts.add(account);
      }

      // Check if student record exists for this account, if not create one
      bool exists = students.any((s) => s.tempId == account.tempId);
      if (!exists && account.role == 'user') {
        students.add(StudentRecord(
          tempId: account.tempId,
          name: account.name,
          email: account.email,
          phone: "-",
          faculty: account.faculty, // might be null
          program: null,
          registeredAt: "Sekarang",
          avatar: account.avatar,
          track: null,
          scores: StudentScores(),
        ));
      }
    });
  }

  void _handleLogout() {
    setState(() {
      currentAccount = null;
    });
  }

  void _handleUpdateStudent(StudentRecord updated) {
    setState(() {
      // 1. Update students list
      int index = students.indexWhere((s) => s.tempId == updated.tempId);
      if (index != -1) {
        students[index] = updated;
      }
      
      // 2. Propagate to currentAccount if it's the same person
      if (currentAccount != null && currentAccount!.tempId == updated.tempId) {
        currentAccount!.name = updated.name;
        currentAccount!.email = updated.email;
        currentAccount!.avatar = updated.avatar;
        currentAccount!.faculty = updated.faculty;
        currentAccount!.npm = updated.npm;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentAccount == null) {
      return AuthScreen(
        onLogin: _handleLogin,
        registeredAccounts: accounts,
      );
    }

    if (currentAccount!.role == 'admin') {
      return AdminShell(
        account: currentAccount!,
        students: students,
        onLogout: _handleLogout,
        onUpdateStudents: (updated) => setState(() => students = updated),
      );
    } else {
      final student = students.firstWhere(
        (s) => s.tempId == currentAccount!.tempId,
        orElse: () => students.first,
      );
      return UserShell(
        account: currentAccount!,
        student: student,
        onLogout: _handleLogout,
        onUpdateStudent: _handleUpdateStudent,
      );
    }
  }
}
