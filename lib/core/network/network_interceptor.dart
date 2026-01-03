import 'package:app/data/data_sources/local/local_storage.dart';
import 'package:dio/dio.dart';

import '../../di/dependency_injection.dart';
import '../utils/app_logger_util.dart';

class NetworkInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final body = response.data;
    if (body != null) {
      AppLogger.debug('body$body');
      final data = body['data'];
      if (data != null && data is Map<String, dynamic>) {
        AppLogger.debug('body2$body');
        final token = data["token"];
        if (token != null && token is String) {
          sl<LocalStorageService>().setBearerToken(token);
          AppLogger.debug('body3$body');
        }
      }
    }
    return handler.next(response);
  }

  @override
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final result = await sl<LocalStorageService>().getBearerToken();

    if (result != null && result.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $result';
    }

    return handler.next(options);
  }

  // void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
  //   final result = localStorageRepository.getBearerToken;
  //   log('result$result');
  //   options.headers['Authorization'] = 'Bearer $result';
  //   // if (result.isNotEmpty) {
  //   //   options.headers['Authorization'] = 'Bearer $result';
  //   // }

  //   return handler.next(options);
  // }
}
