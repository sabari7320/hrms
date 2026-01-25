// core/session/force_logout.dart
import 'dart:async';

class ForceLogout {
  final _controller = StreamController<void>.broadcast();

  Stream<void> get stream => _controller.stream;

  void trigger() {
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  void dispose() {
    _controller.close();
  }
}
