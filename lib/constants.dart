import 'package:flutter/material.dart';

const kPrimary = Color(0xFF1565C0);
const kBg = Colors.white;

/// Icons are stored in Firestore as a String key and mapped back here.
const Map<String, IconData> kServiceIcons = {
  'cleaning': Icons.cleaning_services,
  'repair': Icons.build,
  'electric': Icons.electrical_services,
  'plumbing': Icons.plumbing,
  'delivery': Icons.local_shipping,
  'painting': Icons.format_paint,
  'garden': Icons.yard,
  'tech': Icons.computer,
};

IconData iconFor(String key) =>
    kServiceIcons[key] ?? Icons.miscellaneous_services;

void showMsg(BuildContext context, String text, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(text),
      backgroundColor: error ? Colors.red.shade700 : Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
    ));
}

String? validateEmail(String? v) {
  if (v == null || v.trim().isEmpty) return 'Email is required';
  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
  return ok ? null : 'Enter a valid email address';
}
