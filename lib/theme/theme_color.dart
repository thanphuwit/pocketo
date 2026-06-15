import 'package:flutter/material.dart';

class AppColor {
  static const LinearGradient pktGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF363636), Color(0xFF272727)],
  );
  static final LinearGradient pktGradientBackground = LinearGradient(
    stops: const [0, 0.6, 1],
    colors: [Color(0xFFF0F4FF), Color(0xFFFAFBFF), Color(0xFFEEF2FF)],
  );
  static const Color primary = Color(0xFF000000);
  static const Color secondary = Color(0xFF000000);
  static const Color tertiary = Color(0xFF000000);
}
