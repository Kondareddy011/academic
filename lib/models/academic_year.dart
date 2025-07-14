class AcademicYear {
  final String year;

  AcademicYear({required this.year});

  factory AcademicYear.fromJson(Map<String, dynamic> json) {
    return AcademicYear(year: json['year']);
  }
}
