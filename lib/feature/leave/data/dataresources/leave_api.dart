import 'package:dio/dio.dart';
import 'package:hrms/feature/leave/data/model/leave_history_model.dart';

import 'package:hrms/feature/leave/data/model/leave_response_model.dart';
import 'package:hrms/feature/leave/data/model/leave_type_model.dart';

class LeaveApi {
  final Dio _dio;

  LeaveApi(this._dio);

  Future<LeaveResponseModel> submitLeave(
    Map<String, dynamic> requestData,
  ) async {
    try {
      final response = await _dio.post('/user/leave/apply', data: requestData);
      print(response.statusCode);
      print("Leave submission response: ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LeaveResponseModel.fromJson(response.data);
      } else {
        throw Exception("Failed to submit leave");
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? "Network error occurred");
    } catch (e) {
      throw Exception("An unexpected error occurred: $e");
    }
  }

  Future<List<LeaveTypeModel>> getLeaveTypes() async {
    final res = await _dio.get('/user/leave/types');

    return (res.data as List).map((e) => LeaveTypeModel.fromJson(e)).toList();
  }

  Future<List<LeaveHistoryModel>> fetchLeaveHistory() async {
    final response = await _dio.get('/user/leave/list');

    if (response.statusCode != 200) {
      throw Exception('Failed to load leave history');
    }

    final List data = response.data;
    return data.map((e) => LeaveHistoryModel.fromJson(e)).toList();
  }
}
