import 'package:flutter/material.dart';

import 'di/initializer.dart';
import 'my_app.dart';

void main() {
  Initializer.initialize();
  runApp(const MyApp());
}
