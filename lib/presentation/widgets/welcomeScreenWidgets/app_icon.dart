import 'package:flutter/material.dart';

class AppIcon extends StatelessWidget {
  const AppIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFF605070).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Image.asset(
        "assets/app_icon.png",
        //color: Colors.white,
        height: 70,
      ),
    );
  }
}
