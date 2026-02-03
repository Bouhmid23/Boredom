import 'package:boredom/presentation/widgets/welcomeScreenWidgets/secondary_button.dart';
import 'package:flutter/material.dart' hide Title;

import '../../pages/home_screen.dart';
import '../../pages/profile_setup_screen.dart';
import 'app_icon.dart';
import 'google_button.dart';
import 'title.dart';

class MainCard extends StatelessWidget {
  const MainCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          AppIcon(),
          const SizedBox(height: 24),
          Title(),
          const SizedBox(height: 8),
          const Text(
            "Ready to test your wits?",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 32),
          GoogleButton(),
          const SizedBox(height: 12),
          SecondaryButton(
            text: "Continue as Guest",
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const HomeScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            text: "Create Local Profile",
            outlined: true,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ProfileSetupScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
