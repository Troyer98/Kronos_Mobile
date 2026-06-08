import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class KronosLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('[KRONOS] --> ${options.method} ${options.path}');
      if (options.queryParameters.isNotEmpty) {
        debugPrint('[KRONOS] Query: ${options.queryParameters}');
      }
      if (options.data != null) {
        debugPrint('[KRONOS] Body: ${options.data}');
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '[KRONOS] <-- ${response.statusCode} ${response.requestOptions.path}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '[KRONOS] ERROR ${err.response?.statusCode} ${err.requestOptions.path}: ${err.message}',
      );
    }
    handler.next(err);
  }
}
