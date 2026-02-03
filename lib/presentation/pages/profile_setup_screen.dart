import 'package:flutter/material.dart';

import '../../data/models/avatar_data.dart';
import '../widgets/profileSetupWidgets/avatar_section.dart';
import '../widgets/profileSetupWidgets/header.dart';
import '../widgets/profileSetupWidgets/play_button.dart';
import '../widgets/profileSetupWidgets/step_indicator.dart';
import '../widgets/profileSetupWidgets/username_field.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController _usernameController =
  TextEditingController(text: "TriviaWizard");

  int selectedAvatarIndex = 0;

  final avatars = const [
    AvatarData("CyberBot", Icons.android),
    AvatarData("Gloop", Icons.bug_report),
    AvatarData("Astronut", Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text("Profile Setup"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Header(),
              const SizedBox(height: 32),
              UsernameField(controller: _usernameController),
              const SizedBox(height: 32),
              AvatarSection(
                avatars: avatars,
                selectedIndex: selectedAvatarIndex,
                onSelected: (index) {
                  setState(() => selectedAvatarIndex = index);
                },
              ),
              const Spacer(),
              PlayButton(),
              const SizedBox(height: 12),
              StepIndicator(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
