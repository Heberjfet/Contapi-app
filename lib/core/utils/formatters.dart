import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final _formatter = NumberFormat.currency(
    locale: 'es_MX',
    symbol: '\$',
    decimalDigits: 2,
  );

  static String format(double amount) {
    return _formatter.format(amount);
  }
}

class DateFormatter {
  static final _formatter = DateFormat('dd MMM yyyy', 'es_ES');

  static String format(DateTime date) {
    return _formatter.format(date);
  }

  static final _monthFormatter = DateFormat('MMMM yyyy', 'es_ES');

  static String formatMonth(int month, int year) {
    final date = DateTime(year, month);
    return _monthFormatter.format(date).capitalize();
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

Color hexToColor(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}

extension ColorExtension on Color {
  String toHex() {
    return '#${(toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}
