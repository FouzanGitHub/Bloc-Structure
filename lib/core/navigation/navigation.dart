import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class AppNavigation {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static final _appContext = navigatorKey.currentState!.context;

  static Future<T?> pushNamed<T>(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
  }) {
    return _appContext.pushNamed<T>(
      routeName,
      extra: extra,
      pathParameters: pathParameters ?? {},
    );
  }

  static void clearStackAndNavigateTo(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
  }) {
    // Navigate to the route and clear the stack by resetting to the root
    while (_appContext.canPop()) {
      _appContext.pop();
    }
    _appContext.goNamed(
      routeName,
      extra: extra,
      pathParameters: pathParameters ?? {},
    );
  }

  static void pushReplacementNamed(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
  }) {
    _appContext.replaceNamed(
      routeName,
      extra: extra,
      pathParameters: pathParameters ?? {},
    );
  }

  static void popUntilNamed(String routeName) {
    _appContext.goNamed(routeName);
  }

  static bool get isNotALastRoute => _appContext.canPop();

  static void pop<T>({T? result}) {
    _appContext.pop(result);
  }

  static void exitApp() {
    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else if (Platform.isIOS) {
      exit(0);
    }
  }
}
