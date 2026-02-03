import 'package:flutter/material.dart';

class StepIndicator extends StatelessWidget {
  const StepIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "STEP 1 OF 2",
        style: TextStyle(
          color: Colors.white38,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
