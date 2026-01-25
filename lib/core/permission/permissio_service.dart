import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Requests all required permissions ONCE.
  /// Returns true only if ALL permissions are granted.
  Future<bool> requestAll() async {
    if (!Platform.isAndroid) return true;

    final permissions = <Permission>[
      Permission.camera,
      Permission.locationWhenInUse,
    ];

    final statuses = await permissions.request();

    final cameraGranted = statuses[Permission.camera]?.isGranted ?? false;
    final locationGranted =
        statuses[Permission.locationWhenInUse]?.isGranted ?? false;

    return cameraGranted && locationGranted;
  }
}
