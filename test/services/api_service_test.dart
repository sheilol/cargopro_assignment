import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:my_app/app/services/api_service.dart';

void main() {
  test('friendly error mapping returns Not found for 404', () {
    final svc = ApiService();
    final dioErr = DioException(
      requestOptions: RequestOptions(path: '/objects'),
      response: Response(requestOptions: RequestOptions(path: '/objects'), statusCode: 404),
    );
    final msg = svc.friendlyErrorForTest(dioErr);
    expect(msg, 'Not found.');
  });
}
