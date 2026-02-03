import 'package:flutter/material.dart';

class UsernameField extends StatelessWidget {
  final TextEditingController controller;
  const UsernameField({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Pick a username",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1C2537),
            borderRadius: BorderRadius.circular(28),
          ),
          child: TextField(
            controller: controller,
            maxLength: 15,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              counterText: "",
              hintText: "Username",
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.person, color: Colors.white54),
              suffixIcon:
              const Icon(Icons.casino_outlined, color: Colors.white54),
              border: InputBorder.none,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "Maximum 15 characters",
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}
