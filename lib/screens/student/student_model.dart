
class StudentModel {
  final String id;
  final String name;
  final String email;
  final String studentClass;
  final String rollNumber;

  const StudentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.studentClass,
    required this.rollNumber,
  });

  
  factory StudentModel.fromMap(
    String id,
    Map<String, dynamic> json,
  ) {
    return StudentModel(
      id: id,
      // id: json['id']??'',
      name: json['Name'] ?? '',
      email: json['Email'] ?? '',
      studentClass: json['Class'] ?? '',
      rollNumber: json['Roll Number'] ?? '',
    );
  }

  
  Map<String, dynamic> toMap() {
    return {
      'Name': name,
      'Email': email,
      'Class': studentClass,
      'Roll Number': rollNumber,
    };
  }
}
