import 'employee_status.dart';

class Employee {
  const Employee({
    required this.name,
    required this.email,
    required this.department,
    required this.status,
    this.id,
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    id: json['id']?.toString(),
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    department: json['department'] as String? ?? '',
    status: EmployeeStatus.values.firstWhere(
      (status) => status.name == json['status'],
      orElse: () => EmployeeStatus.inactive,
    ),
  );

  /// Null until the server has created the employee.
  final String? id;
  final String name;
  final String email;
  final String department;
  final EmployeeStatus status;

  /// The id is left out: the server assigns it, and updates carry it in the URL.
  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'department': department,
    'status': status.name,
  };
}
