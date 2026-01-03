import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/features/splash/view/splash_view.dart';
import '../constants/routes.dart';
import 'navigation.dart';
import 'transition_route.dart' as route;

class AppRouter {
  static final router = GoRouter(
    navigatorKey: AppNavigation.navigatorKey,
    routes: [
      route.TransitionRoute.fadeTransitionRoute(
        path: '/',
        name: Routes.splash,
        shouldRedirect: false,
        pageBuilder: (context, state) => const SplashView(),
      ),
    ],
    errorBuilder: (context, state) {
      return const Scaffold(body: Center(child: Text('Page Not Found')));
    },
  );
}
