import 'package:dio/dio.dart';
import 'package:hrms/feature/attendance/data/model/attendance_model.dart';

class AttendanceApi {
  final Dio _dio;

  AttendanceApi(this._dio);

  Future<List<AttendanceModel>> getTodayAttendance() async {
    try {
      final response = await _dio.get('/user/attendance');

      if (response.statusCode == 200) {
        final List data = response.data as List;

        return data.map((e) => AttendanceModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load attendance data");
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? "Network error occurred");
    }
  }
}
