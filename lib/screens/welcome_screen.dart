import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../widgets/servora_header.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const ServoraHeader(
                icon: Icons.account_balance_rounded,
                title: AppStrings.welcomeTitle,
                subtitle: AppStrings.welcomeSubtitle,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => const HomeScreen(),
                      ),
                    );
                  },
                  child: const Text(AppStrings.getStarted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
