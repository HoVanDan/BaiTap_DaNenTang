import 'package:flutter/material.dart';

class ReusableCard extends StatelessWidget {
  final Widget child;

  const ReusableCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E33),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(20),
      child: child,
    );
  }
}
