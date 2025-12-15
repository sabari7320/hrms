import 'package:flutter/material.dart';

class Responsive {
  static double scale(double size, BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width < 360) return size * 0.85; // small devices
    if (width > 420) return size * 1.1; // large devices
    return size;
  }
}
