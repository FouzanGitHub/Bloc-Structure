import 'package:app/data/data_sources/local/local_storage.dart';
import 'package:dio/dio.dart';
import '../../di/dependency_injection.dart';
import '../constants/env_file.dart';
import '../constants/routes.dart';
import '../constants/urls.dart';
import '../navigation/navigation.dart';

class TokenRefreshInterceptor extends Interceptor {
  final Dio dio;

  TokenRefreshInterceptor(this.dio);
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Check if the error is 401 Unauthorized
    if (err.response?.statusCode == 401) {
      final refreshToken = await sl<LocalStorageService>().getRefreshToken();

      // If no refresh token, proceed with the error
      if (refreshToken.isEmpty) {
        await _logoutAndNavigateToLogin();
        return handler.next(err);
      }

      try {
        // Call refresh token API
        final response = await dio.post(
          '$baseUrl${Url.refreshToken}',
          data: {'refreshToken': refreshToken},
          options: Options(headers: {'Content-Type': 'application/json'}),
        );

        if (response.statusCode == 200 &&
            response.data['status'] == 'success') {
          final newAccessToken = response.data['data'] as String?;

          // Validate the new token
          if (newAccessToken != null && newAccessToken.isNotEmpty) {
            // Save new token
            await sl<LocalStorageService>().setBearerToken(newAccessToken);
            // Update the original request headers
            final opts = err.requestOptions;
            opts.headers['Authorization'] = 'Bearer $newAccessToken';

            // Retry the original request
            final cloneResponse = await dio.fetch(opts);
            return handler.resolve(cloneResponse);
          } else {
            // Invalid token in response
            await _logoutAndNavigateToLogin();
            return handler.next(err);
          }
        } else {
          // Refresh token API failed
          await _logoutAndNavigateToLogin();
          return handler.next(err);
        }
      } on DioException catch (dioError) {
        // Handle specific Dio errors
        await _logoutAndNavigateToLogin();
        return handler.next(dioError);
      } catch (e) {
        // Handle other unexpected errors
        await _logoutAndNavigateToLogin();
        return handler.next(err);
      }
    }

    // Pass through other errors
    return handler.next(err);
  }

  Future<void> _logoutAndNavigateToLogin() async {
    await sl<LocalStorageService>().clearAllData();
    // Ensure navigator is available before navigating
    if (AppNavigation.navigatorKey.currentState != null) {
      AppNavigation.clearStackAndNavigateTo(Routes.login);
    }
  }
}
