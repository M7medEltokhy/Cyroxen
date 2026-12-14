import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injector.config.dart';

final getIt = GetIt.instance;

/// Run `dart run build_runner build --delete-conflicting-outputs`
/// after any registration change.
@InjectableInit(preferRelativeImports: true)
Future<void> configureDependencies() async => getIt.init();
