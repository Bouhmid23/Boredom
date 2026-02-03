import 'package:flutter/material.dart';

import '../widgets/welcomeScreenWidgets/footer.dart';
import '../widgets/welcomeScreenWidgets/main_card.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0B1220),
              Color(0xFF0E1628),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              MainCard(),
              const Spacer(),
              Footer(),
            ],
          ),
        ),
      ),
    );
  }
}

