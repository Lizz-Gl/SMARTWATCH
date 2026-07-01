import 'package:flutter/material.dart';

class WatchContainer extends StatelessWidget {
  final Widget child;

  const WatchContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),

        borderRadius: BorderRadius.circular(32),

        border: Border.all(color: const Color(0xFFF0E9FF), width: 1),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(32), child: child),
    );
  }
}
