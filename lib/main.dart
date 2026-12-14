import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'injector.dart';
import 'src/app.dart';

Future<void> main() async {
  // Keep the native launch screen (brand color + logo, see
  // flutter_native_splash.yaml) visible until the first Flutter frame
  // renders, so there is no black gap during engine startup.
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await configureDependencies();
  runApp(const CyroxenApp());
}
