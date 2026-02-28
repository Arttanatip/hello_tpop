import 'package:flutter/material.dart';

class ErrorState extends StatelessWidget {
  final IconData icon;
  final String message;

  const ErrorState({
    super.key,
    this.icon = Icons.error_outline,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.red.withOpacity(0.6), size: 56),
          const SizedBox(height: 12),
          Text(
            message,
            style: const TextStyle(color: Colors.red, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}