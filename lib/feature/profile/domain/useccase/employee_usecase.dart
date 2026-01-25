import 'package:hrms/feature/profile/domain/entity/employee_entity.dart';
import 'package:hrms/feature/profile/domain/repository/employee_repository.dart';

class GetEmployeeDetails {
  final EmployeeRepository repository;

  GetEmployeeDetails(this.repository);

  Future<EmployeeEntity> call() async {
    return await repository.getEmployeeProfile();
  }
}
