import 'package:flutter/material.dart';
import 'package:hrms/feature/auth/presentation/pages/login_page.dart';
import 'package:hrms/feature/auth/presentation/pages/splash_page.dart';
import 'package:hrms/feature/home/presentation/pages/home_page.dart';

class AppRoutes {
  static const login = '/login';
  static const home = '/home';

  static final routes = {
    login: (_) => const LoginPage(),
    home: (_) => const HomePage(),
  };
}
