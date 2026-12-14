import 'dart:async';

import 'package:injectable/injectable.dart';

/// Lets the network layer tell the app that the session is gone
/// without the core depending on any feature.
@lazySingleton
class SessionExpiredNotifier {
  final _controller = StreamController<void>.broadcast();

  Stream<void> get stream => _controller.stream;

  void notify() {
    if (!_controller.isClosed) _controller.add(null);
  }
}
