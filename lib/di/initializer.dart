import '../core/exports/index.dart';

class Initializer {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    await GetStorage.init();

    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );

    // await FlutterLocalization.instance.ensureInitialized();

    // ✅ Initialize GetIt
    AppServiceLocator.initializeAppSl();

    // Localization setup
    // sl<FlutterLocalization>().init(
    //   mapLocales: AppTranslations.appLocales,
    //   initLanguageCode: 'en',
    // );
  }

  static Widget responsiveWrapper(BuildContext context, Widget widget) {
    return ResponsiveBreakpoints.builder(
      child: widget,
      breakpoints: const [
        Breakpoint(start: 0, end: 450, name: MOBILE),
        Breakpoint(start: 451, end: 800, name: TABLET),
        Breakpoint(start: 801, end: 1920, name: DESKTOP),
        Breakpoint(start: 1921, end: double.infinity, name: '4K'),
      ],
    );
  }

  static Future<void> dispose() async {
    // await sl<LocalStorageService>().clear();
    await AppServiceLocator.dispose();
  }

  static void logOut() async {
    await dispose();
    // AppNavigation.popUntilNamed(RouteName.login);
  }
}
