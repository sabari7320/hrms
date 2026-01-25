import 'package:hrms/feature/profile/domain/entity/employee_entity.dart';

class EmployeeModel extends EmployeeEntity {
  const EmployeeModel({
    required super.employeeCode,
    required super.name,
    required super.email,
    required super.department,
    required super.designation,
    required super.propertyCode,
    required super.dateOfJoining,
    super.avatar,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      employeeCode: json['employee_code'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      department: json['department'] ?? '',
      designation: json['designation'] ?? '',
      propertyCode: json['property_code'] ?? '',
      dateOfJoining: json['date_of_joining'] ?? '',
      avatar: json['avatar'], // remains null if null in JSON
    );
  }
}
