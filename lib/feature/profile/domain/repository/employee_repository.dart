import 'package:hrms/feature/profile/domain/entity/employee_entity.dart';

abstract class EmployeeRepository {
  Future<EmployeeEntity> getEmployeeProfile();
}
