class DashboardSummary {
  final int totalAccounts;
  final int totalSchools;
  final int totalMaterials;
  final int totalExams;
  final int totalQuestions;

  DashboardSummary({
    required this.totalAccounts,
    required this.totalSchools,
    required this.totalQuestions,
    required this.totalExams,
    required this.totalMaterials
  });

  factory DashboardSummary.fromJson(Map<String,dynamic> json)
  {
    return DashboardSummary(
      totalAccounts: json['totalAccounts'], 
      totalSchools: json['totalSchools'],
      totalExams: json['totalExams'],
      totalMaterials: json['totalMaterials'],
      totalQuestions: json['totalQuestions']);
  }
}