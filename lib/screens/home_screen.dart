import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../widgets/servora_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.homeTitle)),
      body: const SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: ServoraHeader(
              icon: Icons.home_repair_service_rounded,
              title: AppStrings.appName,
              subtitle: AppStrings.homeSubtitle,
            ),
          ),
        ),
      ),
    );
  }
}
