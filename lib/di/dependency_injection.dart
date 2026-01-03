import '../core/exports/index.dart';

final sl = GetIt.I;

class AppServiceLocator {
  static void initializeAppSl() {
    // 🔹 Core / Utils
    // sl.registerLazySingleton<ConversionUtils>(() => ConversionUtils());

    // 🔹 Services
    sl.registerLazySingleton<LocalStorageService>(
      () => LocalStorageService.instance,
    );

    // sl.registerLazySingleton<AppImageService>(() => AppImageService());
    // sl.registerLazySingleton<NotificationService>(() => NotificationService());
    // sl.registerLazySingleton<LocationService>(() => LocationService());

    // 🔹 Network
    sl.registerLazySingleton<NetworkRepository>(() => NetworkRepository());

    // 🔹 Socket (can be disposed on logout)
    // sl.registerLazySingleton<SocketService>(() => SocketService());

    // 🔹 Localization
    // sl.registerSingleton<FlutterLocalization>(
    //   FlutterLocalization.instance,
    // );
  }

  /// Call on logout
  static Future<void> dispose() async {
    // if (sl.isRegistered<SocketService>()) {
    //   sl<SocketService>().dispose();
    // }

    await sl.reset();
  }
}
