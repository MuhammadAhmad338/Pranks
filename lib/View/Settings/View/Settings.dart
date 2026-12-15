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
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 22, 18, 32),
        children: [
          const _SectionLabel("Prank effects"),
          _SettingsCard(
            children: [
              SwitchListTileWidget(
                title: 'Flash',
                subtitle: 'Flicker the torch with every sound',
                icon: Icons.flash_on_rounded,
                iconGradient: CColors.yellowGradient,
                value: flashlightController.isSwitchEnabled,
                onChanged: (bool value) {
                  flashlightController.setSwitchEnabled(value);
                },
              ),
              const _CardDivider(),
              SwitchListTileWidget(
                title: 'Vibrate',
                subtitle: 'Shake the phone while it plays',
                icon: Icons.vibration_rounded,
                iconGradient: CColors.pinkGradient,
                value: switchViewModel.vibrateSoundSwitch,
                onChanged: (bool value) {
                  switchViewModel.enableVibration(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 26),
          const _SectionLabel("More"),
          _SettingsCard(
            children: [
              _SettingsRow(
                icon: Icons.workspace_premium_rounded,
                gradient: CColors.orangeGradient,
                title: "Subscription",
                onTap: () => Get.to(() => const SubscriptionPage()),
              ),
              const _CardDivider(),
              _SettingsRow(
                icon: Icons.star_rounded,
                gradient: CColors.yellowGradient,
                title: "Rate Us",
                onTap: () async {
                  final Uri url = Uri.parse(
                      "https://play.google.com/store/apps/details?id=com.yourprankname.pranks");
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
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
              const _CardDivider(),
              _SettingsRow(
                icon: Icons.privacy_tip_rounded,
                gradient: CColors.blueGradient,
                title: "Privacy Policy",
                onTap: () async {
                  final Uri url = Uri.parse(
                      'https://sites.google.com/view/pranks-privacy-policy/home');

                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    throw 'Could not launch $url';
                  }
                },
              ),
              const _CardDivider(),
              _SettingsRow(
                icon: Icons.share_rounded,
                gradient: CColors.greenGradient,
                title: "Share App",
                onTap: () {
                  Share.share(
                      'Check out this amazing app: https://play.google.com/store/apps/details?id=com.yourprankname.pranks');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6, bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 18,
          letterSpacing: 1.4,
          color: CColors.inkSoftColor,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CColors.whiteColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CColors.inkColor, width: 2.5),
        boxShadow: CColors.stickerShadow(5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21.5),
        child: Material(
          color: CColors.whiteColor,
          child: Column(children: children),
        ),
      ),
    );
  }
}

class _CardDivider extends StatelessWidget {
  const _CardDivider();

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

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final List<Color> gradient;
  final String title;
  final VoidCallback onTap;

  const _SettingsRow({
    required this.icon,
    required this.gradient,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: SettingsIconChip(icon: icon, gradient: gradient),
      title: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 21,
          letterSpacing: 1,
          color: CColors.inkColor,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: CColors.inkColor,
        size: 28,
      ),
      onTap: onTap,
    );
  }
}
