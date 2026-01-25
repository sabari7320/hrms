class EmployeeEntity {
  final String employeeCode;
  final String name;
  final String email;
  final String department;
  final String designation;
  final String propertyCode;
  final String dateOfJoining;
  final String? avatar;

  // Ensure these are inside curly braces {}
  const EmployeeEntity({
    required this.employeeCode,
    required this.name,
    required this.email,
    required this.department,
    required this.designation,
    required this.propertyCode,
    required this.dateOfJoining,
    this.avatar,
  });
}
