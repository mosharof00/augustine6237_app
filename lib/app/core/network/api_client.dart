import 'package:dio/dio.dart';
import 'package:augustine6237/app/core/utils/logger.dart';
import 'api_endpoints.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoint.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      ) {
    dio.interceptors.add(AuthInterceptor(dio));
    // dio.interceptors.add(
    //   LogInterceptor(
    //     request: true,
    //     requestBody: true,
    //     responseBody: true,
    //     error: true,
    //   ),
    // );
  }

  Future<T> handleRequest<T>(
    Future<Response> Function() request,
    T Function(dynamic data) mapper,
    String apiName,
  ) async {
    try {
      Log.i('[$apiName] Request started');
      final response = await request();
      Log.d(response.data);
      final data = response.data;
      // Some auth endpoints return HTTP 200 with { success: false, message }.
      if (data is Map && data['success'] == false) {
        final message = data['message'] is String &&
                (data['message'] as String).isNotEmpty
            ? data['message'] as String
            : 'Request failed';
        Log.w('[$apiName] $message');
        throw ApiException(
          message,
          statusCode: response.statusCode,
          path: response.requestOptions.uri.toString(),
        );
      }
      return mapper(data);
    } on ApiException {
      rethrow;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final body = e.response?.data;
      final detail = body is Map && body['message'] is String
          ? body['message'] as String
          : null;
      // Auth 401s (bad credentials / unverified email) are expected UX paths.
      if (status == 401 && ApiEndpoint.isAuthPath(e.requestOptions.uri.toString())) {
        Log.w('[$apiName] 401: ${detail ?? e.message}');
      } else {
        Log.e('[$apiName] DioException: ${detail ?? e}');
      }
      throw ApiException.fromDio(e);
    } catch (e, stacktrace) {
      Log.e('[$apiName] Unexpected error: $e\n$stacktrace');
      throw ApiException('Unexpected error: $e');
    }
  }
}
