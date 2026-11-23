
class AdminStatisticsModel {
  final int totalSchools;
  final int totalAccounts;
  final int totalStudents;
  final int totalTeachers;
  final int totalHeadOfSubjects;
  final int totalAdmins;
  final int activeAccounts;
  final int lockedAccounts;
  final int totalAttempts;
  final int totalExams;

  AdminStatisticsModel({
    required this.totalSchools,
    required this.totalAccounts,
    required this.totalStudents,
    required this.totalTeachers,
    required this.totalHeadOfSubjects,
    required this.totalAdmins,
    required this.activeAccounts,
    required this.lockedAccounts,
    required this.totalAttempts,
    required this.totalExams,
  });

  factory AdminStatisticsModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return AdminStatisticsModel(
      totalSchools: json['totalSchools'] ?? 0,
      totalAccounts: json['totalAccounts'] ?? 0,
      totalStudents: json['totalStudents'] ?? 0,
      totalTeachers: json['totalTeachers'] ?? 0,
      totalHeadOfSubjects: json['totalHeadOfSubjects'] ?? 0,
      totalAdmins: json['totalAdmins'] ?? 0,
      activeAccounts: json['activeAccounts'] ?? 0,
      lockedAccounts: json['lockedAccounts'] ?? 0,
      totalAttempts: json['totalAttempts'] ?? 0,
      totalExams: json['totalExams'] ?? 0,
    );
  }
}
