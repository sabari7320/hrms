import 'package:flutter/material.dart';
import 'package:hrms/core/routes/app_routes.dart';

import 'package:hrms/feature/auth/presentation/pages/auth_gate.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HRMS',
      home: const AuthGate(),
      routes: AppRoutes.routes,
    );
  }
}
