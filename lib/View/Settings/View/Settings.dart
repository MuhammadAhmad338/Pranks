import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Controller/flashController.dart';
import '../../../Controller/switchController.dart';
import 'package:pranks/Widgets/switchListTile.dart';
import 'package:pranks/View/Subscription/View/subscription.dart';
import 'package:pranks/View/Overview/View/overview.dart';
import 'package:pranks/View/GetStarted/View/getStarted.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final SwitchViewModel switchViewModel = Get.find<SwitchViewModel>();
    final FlashlightController flashlightController =
        Get.find<FlashlightController>();

    return Scaffold(
      appBar: const CustomAppBar(title: "Settings", showSettingsIcon: false),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
              decoration: BoxDecoration(
                color: CColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: CColors.blackColor, width: 2.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    offset: const Offset(0, 7),
                    blurRadius: 10,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Card(
                elevation: 0, // Remove default card elevation
                margin: EdgeInsets.zero, // Remove default card margin
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    SwitchListTileWidget(
                      title: 'FLASH',
                      value: flashlightController.isSwitchEnabled,
                      onChanged: (bool value) {
                        flashlightController.setSwitchEnabled(value);
                      },
                    ),
                    SwitchListTileWidget(
                      title: 'VIBRATE',
                      value: switchViewModel.vibrateSoundSwitch,
                      onChanged: (bool value) {
                        switchViewModel.enableVibration(value);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 3),
            Container(
              margin: const EdgeInsets.symmetric(
                vertical: 2,
                horizontal: 6,
              ),
              decoration: BoxDecoration(
                color: CColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: CColors.blackColor, width: 2.0),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    spreadRadius: 0,
                    offset: const Offset(0, 7),
                    color: Colors.black.withValues(alpha: 0.2),
                  ),
                ],
              ),
              child: Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _SettingsRow(
                      icon: Icons.info_rounded,
                      title: "Overview",
                      onTap: () => Get.to(() => const OverviewScreen()),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _SettingsRow(
                      icon: Icons.play_circle_rounded,
                      title: "Get Started",
                      onTap: () => Get.to(() => const GetStartedScreen()),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _SettingsRow(
                      icon: Icons.workspace_premium_rounded,
                      title: "Subscription",
                      onTap: () => Get.to(() => const SubscriptionPage()),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _SettingsRow(
                      icon: Icons.star_rounded,
                      title: "Rate Us",
                      onTap: () async {
                        final Uri url = Uri.parse(
                            "https://play.google.com/store/apps/details?id=com.yourprankname.pranks");
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url,
                              mode: LaunchMode.externalApplication);
                        } else {
                          // fallback message
                          Get.snackbar(
                            "Error",
                            "Could not open the store link.",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _SettingsRow(
                      icon: Icons.privacy_tip_rounded,
                      title: "Privacy Policy",
                      onTap: () async {
                        final Uri url = Uri.parse(
                            'https://sites.google.com/view/pranks-privacy-policy/home');

                        if (await canLaunchUrl(url)) {
                          await launchUrl(url,
                              mode: LaunchMode.externalApplication);
                        } else {
                          throw 'Could not launch $url';
                        }
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _SettingsRow(
                      icon: Icons.share_rounded,
                      title: "Share Apps",
                      onTap: () {
                        Share.share(
                            'Check out this amazing app: https://play.google.com/store/apps/details?id=com.yourprankname.pranks');
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: CColors.purpleAccentColor),
      title: Text(
        title,
        style: const TextStyle(fontSize: 20),
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
