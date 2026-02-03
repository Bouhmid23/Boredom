import 'package:flutter/material.dart';

class Title extends StatelessWidget {
  const Title({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        text: 'Boredom',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        children: [
          TextSpan(
            text: 'Battle',
            style: TextStyle(
              color: Color(0xFF2F80ED),
            ),
          ),
        ],
      ),
    );
  }
}
