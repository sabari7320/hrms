import 'package:dio/dio.dart';

import 'package:hrms/feature/punch/data/model/pucnch_model.dart';

class PunchApi {
  final Dio _dio;

  PunchApi(this._dio);

  /// Returns a List of PunchModels
  Future<List<PunchModel>> getPunchHistory() async {
    try {
      final response = await _dio.get('/user/punches');

      if (response.statusCode == 200) {
        print("puching lists ");
        // Parse list of objects
        List<dynamic> data = response.data;
        return data.map((json) => PunchModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load punch history");
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? "Network error occurred");
    } catch (e) {
      throw Exception("An unexpected error occurred: $e");
    }
  }
}
