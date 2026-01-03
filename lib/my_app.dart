import 'core/exports/index.dart';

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
