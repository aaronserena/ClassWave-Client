class Student {
  final String studentId;
  final String name;
  final String course;
  final String yearLevel;
  final String section;
  final bool isActive;

  Student({
    required this.studentId,
    required this.name,
    required this.course,
    required this.yearLevel,
    required this.section,
    required this.isActive,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      studentId: json['student_id'],
      name: json['name'],
      course: json['course'],
      yearLevel: json['year_level'],
      section: json['section'],
      isActive: json['is_active'] == 't' || json['is_active'] == true,
    );
  }
}
