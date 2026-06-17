enum DocStatus { missing, uploaded, reviewing, verified, rejected }
enum StudentStatus { incomplete, pending, complete, rejected }
enum AdmissionTrack { mandiri, prestasi, pindahan, kerjasama, internasional }
enum SelectionStatus { lulus, cadangan, tidakLulus, pending }

class StudentScores {
  double exam;
  double report;
  double achievement;
  double finalScore;

  StudentScores({
    this.exam = 0,
    this.report = 0,
    this.achievement = 0,
    this.finalScore = 0,
  });

  Map<String, dynamic> toJson() => {
    'exam': exam,
    'report': report,
    'achievement': achievement,
    'finalScore': finalScore,
  };
}

class Account {
  String name;
  String email;
  final String role;
  final String tempId;
  String? npm;
  String? faculty;
  String avatar;

  Account({
    required this.name,
    required this.email,
    required this.role,
    required this.tempId,
    this.npm,
    this.faculty,
    required this.avatar,
  });
}

class StudentRecord {
  final String tempId;
  String? npm;
  String name;
  String email;
  String phone;
  String? faculty;
  String? program;
  final String registeredAt;
  StudentStatus status;
  String avatar;
  int docsUploaded;
  int docsTotal;
  List<Map<String, dynamic>> uploadedFiles; // [{ "id": "ktp", "status": DocStatus, "name": "..." }]
  bool trackLocked;
  bool registrationPaid;
  
  // New Fields for Persistence
  String nik;
  String schoolName;
  String graduationYear;
  
  // PMB Features
  AdmissionTrack? track;
  SelectionStatus selectionStatus;
  StudentScores scores;
  int? ranking;

  StudentRecord({
    required this.tempId,
    this.npm,
    required this.name,
    required this.email,
    required this.phone,
    this.faculty,
    this.program,
    required this.registeredAt,
    this.status = StudentStatus.incomplete,
    required this.avatar,
    this.docsUploaded = 0,
    this.docsTotal = 7,
    List<Map<String, dynamic>>? uploadedFiles,
    this.trackLocked = false,
    this.registrationPaid = false,
    this.nik = "",
    this.schoolName = "",
    this.graduationYear = "",
    this.track,
    this.selectionStatus = SelectionStatus.pending,
    required this.scores,
    this.ranking,
  }) : uploadedFiles = uploadedFiles ?? [];
}

class RegistrationData {
  String fullName;
  String nik;
  String city;
  String dob;
  String gender;
  String address;
  String? phone;
  String faculty;
  String major;
  String intake;
  String shift;
  String schoolName;
  String schoolCity;
  String graduationYear;
  String gpa;
  String? submittedAt;

  RegistrationData({
    required this.fullName,
    required this.nik,
    required this.city,
    required this.dob,
    required this.gender,
    required this.address,
    this.phone,
    required this.faculty,
    required this.major,
    required this.intake,
    required this.shift,
    required this.schoolName,
    required this.schoolCity,
    required this.graduationYear,
    required this.gpa,
    this.submittedAt,
  });
}

class AuditLog {
  final String timestamp;
  final String message;
  final String type; // success, info, warning, danger
  final dynamic icon;

  AuditLog({
    required this.timestamp,
    required this.message,
    required this.type,
    this.icon,
  });
}
