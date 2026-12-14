
class StaffModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String department;

  const StaffModel({
    required this.department,
    required this.email,
    required this.id,
    required this.name,
    required this.role,
  });

  factory StaffModel.fromMap(
    String id,
    Map<String, dynamic> json,
  ) {
    return StaffModel(
      id: id,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      department: json['department'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'role': role,
      'department': department,
    };
  }
}
