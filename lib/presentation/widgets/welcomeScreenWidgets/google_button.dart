import 'package:flutter/material.dart';

class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2F80ED),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
        ),
        icon: Image.asset("assets/icons/google.png", width: 28,color: Colors.white,),
        label: const Text(
          "Sign in with Google",
          style: TextStyle(fontSize: 16),
        ),
        onPressed: () {},
      ),
    );
  }
}
