import 'package:app/core/navigation/route_management.dart';

import 'package:toastification/toastification.dart';

import 'core/exports/index.dart';
import 'core/themes/app_theme.dart';
import 'di/initializer.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        theme: AppTheme.getTheme(context),
        builder: (context, widget) {
          return Initializer.responsiveWrapper(context, widget!);
        },
      ),
    );
  }
}
