import 'dart:async';

import 'dart:async';

class AuthSessionManager {
  final StreamController<void> _controller = StreamController<void>.broadcast();

  /// Exposed stream for listening
  Stream<void> get stream => _controller.stream;

  /// Trigger forced logout (401, refresh fail, etc.)
  void forceLogout() {
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  void dispose() {
    _controller.close();
  }
}
