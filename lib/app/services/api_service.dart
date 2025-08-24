import 'package:dio/dio.dart';
import '../models/object_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.restful-api.dev',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<List<ApiObject>> fetchObjects({int page = 1, int limit = 20}) async {
    try {
      final res = await _dio.get('/objects', queryParameters: {
        'page': page,
        'size': limit,
      });
      final data = res.data;
      if (data is List) {
        return data.map((e) => ApiObject.fromJson(e)).toList();
      } else if (data is Map && data['data'] is List) {
        return (data['data'] as List)
            .map((e) => ApiObject.fromJson(e))
            .toList();
      }
      return [];
    } on DioException catch (e) {
      throw Exception(_friendlyError(e));
    }
  }

  Future<ApiObject> fetchObject(String id) async {
    try {
      final res = await _dio.get('/objects/$id');
      return ApiObject.fromJson(res.data);
    } on DioException catch (e) {
      throw Exception(_friendlyError(e));
    }
  }

  Future<ApiObject> createObject(ApiObject obj) async {
    try {
      final res = await _dio.post('/objects', data: obj.toJson());
      return ApiObject.fromJson(res.data);
    } on DioException catch (e) {
      throw Exception(_friendlyError(e));
    }
  }

  Future<ApiObject> updateObject(ApiObject obj) async {
    if (obj.id == null) throw Exception('ID required for update');
    try {
      final res = await _dio.put('/objects/${obj.id}', data: obj.toJson());
      return ApiObject.fromJson(res.data);
    } on DioException catch (e) {
      throw Exception(_friendlyError(e));
    }
  }

  Future<void> deleteObject(String id) async {
    try {
      await _dio.delete('/objects/$id');
    } on DioException catch (e) {
      throw Exception(_friendlyError(e));
    }
  }

  String _friendlyError(DioException e) {
    final code = e.response?.statusCode;
    final msg = e.response?.data is Map ? e.response?.data['message'] : null;
    if (code == 400) return msg ?? 'Invalid request.';
    if (code == 401 || code == 403) return 'Permission denied.';
    if (code == 404) return 'Not found.';
    if (e.type == DioExceptionType.connectionTimeout) return 'Network timeout.';
    if (e.type == DioExceptionType.connectionError) return 'Network error.';
    return 'Unexpected error. Please try again.';
  }

  // Expose for tests (optional)
  String friendlyErrorForTest(DioException e) => _friendlyError(e);
}
