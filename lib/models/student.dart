class Student {
  final String name;
  final String rollNumber;
  final String parentMobile;
  final String studentMobile;

  Student({
    required this.name,
    required this.rollNumber,
    required this.parentMobile,
    required this.studentMobile,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      name: json['name'] ?? '',
      rollNumber: json['rollNumber'] ?? '',
      parentMobile: json['parentMobile'] ?? '',
      studentMobile: json['studentMobile'] ?? '',
    );
  }
}
