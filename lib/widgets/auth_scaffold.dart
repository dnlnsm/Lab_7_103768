import 'package:flutter/material.dart';
import '../constants.dart';

/// Simple shared layout for the Register and Login pages.
class AuthScaffold extends StatelessWidget {
  final String title, subtitle;
  final Widget child;
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: kPrimary,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(children: [
              const Icon(Icons.home_repair_service, color: kPrimary, size: 56),
              const SizedBox(height: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold, color: kPrimary)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 28),
              child,
            ]),
          ),
        ),
      ),
    );
  }
}
