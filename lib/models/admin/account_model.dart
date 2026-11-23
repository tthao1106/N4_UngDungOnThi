class AccountModel {
  final String accountId;
  final String email;
  final String fullName;
  final String? avatar;

  final String roleId;
  final String roleName;

  final String? schoolId;
  final String? schoolName;

  final String? subjectId;
  final String? subjectName;

  final String? appointmentDate;

  final int status;
  final DateTime? createdDate;

  AccountModel({
    required this.accountId,
    required this.email,
    required this.fullName,
    this.avatar,
    required this.roleId,
    required this.roleName,
    this.schoolId,
    this.schoolName,
    this.subjectId,
    this.subjectName,
    this.appointmentDate,
    required this.status,
    this.createdDate,
  });

  bool get isFreeCandidate =>
      roleId == 'R01' && schoolId == null;

  bool get isActive => status == 1;

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      accountId: json['accountId']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      avatar: json['avatar']?.toString(),
      roleId: json['roleId']?.toString() ?? '',
      roleName: json['roleName']?.toString() ?? '',
      schoolId: json['schoolId']?.toString(),
      schoolName: json['schoolName']?.toString(),
      subjectId: json['subjectId']?.toString(),
      subjectName: json['subjectName']?.toString(),
      appointmentDate: json['appointmentDate']?.toString(),
      status: (json['status'] as num?)?.toInt() ?? 0,
      createdDate: json['createdDate'] != null
          ? DateTime.tryParse(json['createdDate'].toString())
          : null,
    );
  }
}