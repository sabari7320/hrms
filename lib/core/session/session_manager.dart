import 'dart:async';

enum AuthSessionEvent { loggedIn, loggedOut }

class AuthSessionManager {
  final StreamController<AuthSessionEvent> _controller =
      StreamController<AuthSessionEvent>.broadcast();

  Stream<AuthSessionEvent> get stream => _controller.stream;

  void loggedIn() {
    if (!_controller.isClosed) {
      _controller.add(AuthSessionEvent.loggedIn);
    }
  }

  void loggedOut() {
    if (!_controller.isClosed) {
      _controller.add(AuthSessionEvent.loggedOut);
    }
  }

  void dispose() {
    _controller.close();
  }
}
