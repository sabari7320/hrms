import 'package:dio/dio.dart';
import 'package:hrms/feature/dashboard/dataresources/model/dashboard_attendance_model.dart';
import 'package:hrms/feature/dashboard/dataresources/model/dashboard_doc_model.dart';

class DashboardApi {
  final Dio _dio;

  DashboardApi(this._dio);

  /// Fetches attendance statistics
  Future<AttendanceCountsModel> getAttendanceCounts() async {
    try {
      final response = await _dio.get('/user/attendance/summary');

      if (response.statusCode == 200) {
        print("attendance summary data result:");
        print(response.data);
        return AttendanceCountsModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load attendance counts");
      }
    } on DioException catch (e) {
      // Use helper to parse Dio specific errors
      throw Exception(e.response?.data['message'] ?? "Network error occurred");
    } catch (e) {
      throw Exception("An unexpected error occurred: $e");
    }
  }

  /// Fetches the list of documents/PDFs
  Future<DashboardDocumentsModel> getDashboardDocuments() async {
    try {
      final response = await _dio.get('/dashboard/documents');

      if (response.statusCode == 200) {
        return DashboardDocumentsModel.fromJson(response.data['data']);
      } else {
        throw Exception("Failed to load documents");
      }
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? "Failed to connect to server",
      );
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
