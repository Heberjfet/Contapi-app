import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Background colors
  static const Color background = Color(0xFFFEF9F1);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF9F3E9);
  static const Color surfaceContainer = Color(0xFFF3EDE1);
  static const Color surfaceContainerHigh = Color(0xFFEEE8D9);
  static const Color surfaceContainerHighest = Color(0xFFE9E2D1);

  // Text colors
  static const Color textPrimary = Color(0xFF373530);
  static const Color textSecondary = Color(0xFF787774);

  // Primary color (blue CTA)
  static const Color primary = Color(0xFF487CA5);
  static const Color primaryContainer = Color(0xFFCCE5FF);

  // Income/expense colors
  static const Color income = Color(0xFF548164);
  static const Color expense = Color(0xFFC4554D);

  // Warning/budget colors
  static const Color warning = Color(0xFFC29343);

  // Category colors
  static const Map<String, CategoryColor> categories = {
    'comida': CategoryColor(Color(0xFFEEF3ED), Color(0xFF548164)),
    'transporte': CategoryColor(Color(0xFFE9F3F7), Color(0xFF487CA5)),
    'servicios': CategoryColor(Color(0xFFFAF3DD), Color(0xFFC29343)),
    'entretenimiento': CategoryColor(Color(0xFFF6F3F8), Color(0xFF8A67AB)),
    'salud': CategoryColor(Color(0xFFF9F2F5), Color(0xFFB35488)),
    'educacion': CategoryColor(Color(0xFFF3EEEE), Color(0xFF976D57)),
    'shopping': CategoryColor(Color(0xFFF8ECDF), Color(0xFFCC782F)),
    'hogar': CategoryColor(Color(0xFFF6F3F8), Color(0xFF8A67AB)),
    'suscripciones': CategoryColor(Color(0xFFE9F3F7), Color(0xFF487CA5)),
    'otros': CategoryColor(Color(0xFFFAECEC), Color(0xFFC4554D)),
    'salario': CategoryColor(Color(0xFFEEF3ED), Color(0xFF548164)),
    'freelance': CategoryColor(Color(0xFFE9F3F7), Color(0xFF487CA5)),
    'ingreso_extra': CategoryColor(Color(0xFFFAF3DD), Color(0xFFC29343)),
    'inversiones': CategoryColor(Color(0xFFF6F3F8), Color(0xFF8A67AB)),
    'otros_ingresos': CategoryColor(Color(0xFFFAECEC), Color(0xFFC4554D)),
  };
}

class CategoryColor {
  final Color background;
  final Color text;

  const CategoryColor(this.background, this.text);
}
