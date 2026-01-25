import 'package:dio/dio.dart';

import 'package:hrms/feature/profile/data/model/employee_model.dart';

class EmployeeApi {
  final Dio _dio;

  EmployeeApi(this._dio);

  /// Fetches employee profile details
  Future<EmployeeModel> getEmployeeProfile() async {
    try {
      // Replace with your actual endpoint
      final response = await _dio.get('/user/profile');

      print("profile response: ${response.data}");
      if (response.statusCode == 200) {
        // response.data contains the JSON object provided in your initial prompt
        return EmployeeModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load employee profile");
      }
    } on DioException catch (e) {
      // Use helper to parse Dio specific errors
      throw Exception(e.response?.data['message'] ?? "Network error occurred");
    } catch (e) {
      throw Exception("An unexpected error occurred: $e");
    }
  }
}
