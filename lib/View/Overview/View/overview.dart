import 'package:get/get.dart';
import '../../Home/View/home.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Overview",
        showSettingsIcon: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32.0),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: CColors.yellowGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/pranksounds.png",
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "PRANKS",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: CColors.blackColor,
                      shadows: [
                        Shadow(
                          color: CColors.blackColor,
                          offset: Offset(0, 2),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Version 1.0.1",
                    style: TextStyle(
                      fontSize: 16,
                      color: CColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "About This App",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: CColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Pranks is the ultimate sound prank app that brings endless fun and laughter to your life. With a wide collection of hilarious sounds, you can prank your friends, family, and coworkers anytime, anywhere!",
                    style: TextStyle(
                      fontSize: 16,
                      color: CColors.blackColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    "Features",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: CColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const _FeatureTile(
                    icon: Icons.library_music_rounded,
                    title: "Sound Library",
                    description:
                        "Access dozens of funny sounds including farts, burps, doorbells, and more.",
                    gradient: CColors.purpleGradient,
                  ),
                  const SizedBox(height: 12),
                  const _FeatureTile(
                    icon: Icons.flash_on_rounded,
                    title: "Flash Integration",
                    description:
                        "Combine sounds with flashlight effects for maximum impact.",
                    gradient: CColors.yellowGradient,
                  ),
                  const SizedBox(height: 12),
                  const _FeatureTile(
                    icon: Icons.vibration_rounded,
                    title: "Vibration Support",
                    description:
                        "Add vibration to your pranks for a more realistic experience.",
                    gradient: CColors.pinkGradient,
                  ),
                  const SizedBox(height: 12),
                  const _FeatureTile(
                    icon: Icons.share_rounded,
                    title: "Easy Sharing",
                    description:
                        "Share the app with friends and spread the laughter.",
                    gradient: CColors.greenGradient,
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    "How to Use",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: CColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const _StepTile(
                    stepNumber: "1",
                    title: "Choose a Category",
                    description:
                        "Browse through our collection of prank sound categories.",
                  ),
                  const SizedBox(height: 12),
                  const _StepTile(
                    stepNumber: "2",
                    title: "Select a Sound",
                    description: "Tap on any sound to play it instantly.",
                  ),
                  const SizedBox(height: 12),
                  const _StepTile(
                    stepNumber: "3",
                    title: "Prank Away!",
                    description:
                        "Play the sound at the perfect moment to surprise your friends.",
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('hasSeenOnboarding', true);
                        Get.offAll(() => const HomeScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: CColors.purpleAccentColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Start Pranking!",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: CColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final List<Color> gradient;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CColors.blackColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: CColors.whiteColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 32,
              color: CColors.purpleAccentColor,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: CColors.blackColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: CColors.blackColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String description;

  const _StepTile({
    required this.stepNumber,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: CColors.purpleAccentColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              stepNumber,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: CColors.whiteColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CColors.blackColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: CColors.blackColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
