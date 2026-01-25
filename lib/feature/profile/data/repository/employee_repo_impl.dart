import 'package:hrms/feature/profile/data/datasources/em_profile_api.dart';
import 'package:hrms/feature/profile/domain/entity/employee_entity.dart';
import 'package:hrms/feature/profile/domain/repository/employee_repository.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeApi api;

  EmployeeRepositoryImpl(this.api);

  @override
  Future<EmployeeEntity> getEmployeeProfile() async {
    print("Employee Repo Impl: Fetching Profile");

    // API returns EmployeeModel
    final response = await api.getEmployeeProfile();

    // Map Model data to a new instance of the Domain Entity
    return EmployeeEntity(
      employeeCode: response.employeeCode,
      name: response.name,
      email: response.email,
      department: response.department,
      designation: response.designation,
      propertyCode: response.propertyCode,
      dateOfJoining: response.dateOfJoining,
      avatar: response.avatar,
    );
  }
}
