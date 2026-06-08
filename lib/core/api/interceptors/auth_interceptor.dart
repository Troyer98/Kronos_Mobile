import 'package:dio/dio.dart';
import '../../services/storage_service.dart';
import '../../constants/storage_keys.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await StorageService.instance.getString(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      try {
        await _refreshToken();
        final token = await StorageService.instance.getString(StorageKeys.accessToken);
        err.requestOptions.headers['Authorization'] = 'Bearer $token';
        final response = await Dio().fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (_) {
        await StorageService.instance.clear();
      }
    }
    handler.next(err);
  }

  Future<void> _refreshToken() async {
    // Implement token refresh logic here
    throw UnimplementedError('Token refresh not implemented');
  }
}
