import 'package:flutter/material.dart';

abstract class AppColors {
  Color get primary;
  Color get onPrimary;
  Color get secondary;
  Color get onSecondary;
  Color get error;
  Color get onError;
  Color get surface;
  Color get onSurface;
  Color get inputs;
  Color get stroke;
  Color get disable;
  Brightness get brightness;
}

class LightColors extends AppColors {
  @override
  Color get primary => const Color(0xFF0E3A99);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFF686868);

  @override
  Color get onSecondary => const Color(0xFF1C1C1C);

  @override
  Color get error => const Color(0xFFFF3232);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFF4F7FF);

  @override
  Color get onSurface => const Color(0xFF1C1C1C);

  @override
  Color get inputs => const Color(0xFFFFFFFF);

  @override
  Color get stroke => const Color(0xFFF0F0F0);

  @override
  Color get disable => const Color(0xFFB9B9B9);

  @override
  Brightness get brightness => Brightness.light;
}

class DarkColors extends AppColors {
  @override
  Color get primary => const Color(0xFF457AED);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFFB9B9B9);

  @override
  Color get onSecondary => const Color(0xFFFFFFFF);

  @override
  Color get error => const Color(0xFFFF3232);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFF000F30);

  @override
  Color get onSurface => const Color(0xFFFFFFFF);

  @override
  Color get inputs => const Color(0xFF001440);

  @override
  Color get stroke => const Color(0xFF002D8F);

  @override
  Color get disable => const Color(0xFFB9B9B9);

  @override
  Brightness get brightness => Brightness.dark;
}
