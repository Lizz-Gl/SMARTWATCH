import 'package:flutter/material.dart';

class WatchContainer extends StatelessWidget {
  final Widget child;

  const WatchContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 450,
        height: 450,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFFFF8FC),
          border: Border.all(color: const Color(0xFFE9D5FF), width: 6),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 25,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: ClipOval(
          child: Material(
            color: const Color(0xFFFFF8FC),
            child: SafeArea(
              child: Padding(padding: const EdgeInsets.all(18), child: child),
            ),
          ),
        ),
      ),
    );
  }
}
