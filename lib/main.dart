import 'core/exports/index.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  Initializer.initialize();
  runApp(const MyApp());
}
