import 'package:flutter_dotenv/flutter_dotenv.dart';

final baseUrl = dotenv.env['BASE_URL'];
final socketBaseUrl = dotenv.env['SOCKET_BASE_URL'];
final mapKey = dotenv.env['MAP_KEY'];
final stripePublic = dotenv.env['STRIPE_PUBLIC'];
final stripeSecret = dotenv.env['STRIPE_SECRET'];
final googleClientId = dotenv
    .env['878193231566-l5q5ma58a3blbc5ac195h2ebllv6g8j5.apps.googleusercontent.com'];
final revenueCatAndroid = dotenv.env['REVENUE_CAT_ANDROID'];
final revenueCatTest = dotenv.env['REVENUE_CAT_TEST'];
final revenueCatIos = dotenv.env['REVENUE_CAT_IOS'];
final adMobAndroid = dotenv.env['AD_MOB_ANDROID'];
final adMobIos = dotenv.env['AD_MOB_IOS'];
