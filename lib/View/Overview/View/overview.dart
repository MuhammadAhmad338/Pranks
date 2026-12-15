import 'package:get/get.dart';
import '../../Home/View/home.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Utils/const.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pranks/Widgets/appLogo.dart';
import 'package:pranks/Widgets/chunkyButton.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Widgets/strokeText.dart';
import 'package:pranks/Widgets/switchListTile.dart' show SettingsIconChip;

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  void _startPranking() {
    GetStorage().write(hasSeenOnboardingKey, true);
    Get.offAll(() => const HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Overview",
        showSettingsIcon: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
        children: [
          // Hero
          Container(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: CColors.orangeGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: CColors.inkColor, width: 2.5),
              boxShadow: CColors.stickerShadow(5),
            ),
            child: Column(
              children: [
                const AppLogo(size: 110),
                const SizedBox(height: 18),
                const StrokeText("PRANKS", fontSize: 48),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                  decoration: BoxDecoration(
                    color: CColors.inkColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "VERSION 1.0.1",
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 1.4,
                      color: CColors.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const _SectionTitle("About this app"),
          const _Card(
            child: Text(
              "Pranks is the ultimate sound prank app that brings endless fun and laughter to your life. With a wide collection of hilarious sounds, you can prank your friends, family, and coworkers anytime, anywhere!",
              style: TextStyle(
                fontSize: 17,
                letterSpacing: 0.6,
                height: 1.4,
                color: CColors.inkColor,
              ),
            ),
          ),
          const SizedBox(height: 28),
          const _SectionTitle("Features"),
          const _Card(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _FeatureTile(
                  icon: Icons.library_music_rounded,
                  title: "Sound Library",
                  description:
                      "Access dozens of funny sounds including farts, burps, doorbells, and more.",
                  gradient: CColors.purpleGradient,
                ),
                _Divider(),
                _FeatureTile(
                  icon: Icons.flash_on_rounded,
                  title: "Flash Integration",
                  description:
                      "Combine sounds with flashlight effects for maximum impact.",
                  gradient: CColors.yellowGradient,
                ),
                _Divider(),
                _FeatureTile(
                  icon: Icons.vibration_rounded,
                  title: "Vibration Support",
                  description:
                      "Add vibration to your pranks for a more realistic experience.",
                  gradient: CColors.pinkGradient,
                ),
                _Divider(),
                _FeatureTile(
                  icon: Icons.share_rounded,
                  title: "Easy Sharing",
                  description:
                      "Share the app with friends and spread the laughter.",
                  gradient: CColors.greenGradient,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const _SectionTitle("How to use"),
          const _StepTile(
            stepNumber: "1",
            title: "Choose a Category",
            description:
                "Browse through our collection of prank sound categories.",
            gradient: CColors.blueGradient,
          ),
          const _StepTile(
            stepNumber: "2",
            title: "Select a Sound",
            description: "Tap on any sound to play it instantly.",
            gradient: CColors.pinkGradient,
          ),
          const _StepTile(
            stepNumber: "3",
            title: "Prank Away!",
            description:
                "Play the sound at the perfect moment to surprise your friends.",
            gradient: CColors.greenGradient,
            isLast: true,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: CColors.creamColor,
          boxShadow: [
            BoxShadow(
              color: CColors.inkColor.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
            child: ChunkyButton(
              label: "Start Pranking!",
              icon: Icons.arrow_forward_rounded,
              onTap: _startPranking,
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6, bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 24,
          letterSpacing: 1.4,
          color: CColors.inkColor,
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const _Card({required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: CColors.whiteColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CColors.inkColor, width: 2.5),
        boxShadow: CColors.stickerShadow(5),
      ),
      child: child,
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1.5,
      indent: 74,
      endIndent: 16,
      color: CColors.inkColor.withValues(alpha: 0.1),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettingsIconChip(icon: icon, gradient: gradient),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 20,
                    letterSpacing: 1,
                    color: CColors.inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 15,
                    letterSpacing: 0.5,
                    height: 1.3,
                    color: CColors.inkSoftColor,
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

/// Numbered step with a dashed-style connector line to the next step.
class _StepTile extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String description;
  final List<Color> gradient;
  final bool isLast;

  const _StepTile({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.gradient,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 52,
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: CColors.inkColor, width: 2.5),
                    boxShadow: CColors.stickerShadow(3),
                  ),
                  child: Center(
                    child: Text(
                      stepNumber,
                      style: const TextStyle(
                        fontSize: 24,
                        color: CColors.inkColor,
                      ),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 3,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: CColors.inkColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 6, bottom: isLast ? 0 : 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 21,
                      letterSpacing: 1,
                      color: CColors.inkColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 15,
                      letterSpacing: 0.5,
                      height: 1.3,
                      color: CColors.inkSoftColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
