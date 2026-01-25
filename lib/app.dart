import 'package:flutter/material.dart';
import 'package:hrms/core/routes/app_routes.dart';
import 'package:hrms/core/theme/app_theme.dart';

import 'package:hrms/feature/auth/presentation/pages/auth_gate.dart';
import 'package:upgrader/upgrader.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      title: 'HRMS',
      home: UpgradeAlert(child: const AuthGate()),
      routes: AppRoutes.routes,
    );
  }
}
