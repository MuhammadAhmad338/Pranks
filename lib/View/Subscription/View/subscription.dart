import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/appLogo.dart';
import 'package:pranks/Widgets/chunkyButton.dart';
import 'package:pranks/Widgets/strokeText.dart';
import 'package:pranks/Widgets/tappable.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Controller/subscriptionController.dart';

const _gold = Color(0xFFFFC83D);

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final SubscriptionController controller = Get.put(SubscriptionController());

  /// First plan is pre-selected so "Subscribe" works in one tap.
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Premium",
        showSettingsIcon: false,
        trailingActions: [
          Tappable(
            onTap: () {
              controller.restorePurchases();
              Get.snackbar(
                'Restoring Purchases',
                'Checking for previous purchases...',
                duration: const Duration(seconds: 2),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: CColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: CColors.inkColor, width: 2),
                boxShadow: CColors.stickerShadow(3),
              ),
              child: const Text(
                'RESTORE',
                style: TextStyle(
                  fontSize: 15,
                  letterSpacing: 1,
                  color: CColors.inkColor,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                color: CColors.inkColor,
              ),
            ),
          );
        }

        if (controller.isSubscribed.value) {
          return _StatusView(
            icon: Icons.verified_rounded,
            iconGradient: CColors.greenGradient,
            title: "You're a Premium Prankster!",
            message:
                'You have full access to all premium pranks and sound effects!',
            buttonLabel: 'Continue Pranking',
            buttonIcon: Icons.arrow_forward_rounded,
            onButtonTap: () => Get.back(),
          );
        }

        final currentOffering = controller.offerings.value?.current;
        if (currentOffering == null ||
            currentOffering.availablePackages.isEmpty) {
          return _StatusView(
            icon: Icons.workspace_premium_rounded,
            iconGradient: CColors.yellowGradient,
            title: 'No Subscription Packages Available',
            message:
                'Please make sure your Google Play / RevenueCat products and offerings are configured and active.',
            buttonLabel: 'Retry',
            buttonIcon: Icons.refresh_rounded,
            onButtonTap: () => controller.initPurchases(),
          );
        }

        final packages = currentOffering.availablePackages;
        if (selectedIndex >= packages.length) selectedIndex = 0;

        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 24, 18, 16),
                children: [
                  // Hero
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2D2748), CColors.inkColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: CColors.inkColor, width: 2.5),
                      boxShadow: CColors.stickerShadow(5),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            const AppLogo(size: 104),
                            Positioned(
                              top: -14,
                              right: -14,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _gold,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: CColors.inkColor, width: 2.5),
                                ),
                                child: const Icon(
                                  Icons.workspace_premium_rounded,
                                  color: CColors.inkColor,
                                  size: 24,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const StrokeText(
                          "UNLOCK ALL PRANKS",
                          fontSize: 36,
                          fillColor: _gold,
                          strokeColor: Color(0xFF0E0C17),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Every sound. Every category. No limits.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            letterSpacing: 0.8,
                            color: Color(0xFFCFC8E6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Benefits
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    decoration: BoxDecoration(
                      color: CColors.whiteColor,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: CColors.inkColor, width: 2.5),
                      boxShadow: CColors.stickerShadow(5),
                    ),
                    child: Column(
                      children: [
                        _buildBenefitRow(Icons.lock_open_rounded,
                            "Unlock all premium prank sounds"),
                        _buildBenefitRow(
                            Icons.block_rounded, "No advertisements"),
                        _buildBenefitRow(Icons.new_releases_rounded,
                            "Early access to new pranks"),
                        _buildBenefitRow(
                            Icons.refresh_rounded, "Regular content updates"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  const Padding(
                    padding: EdgeInsets.only(left: 6, bottom: 12),
                    child: Text(
                      "CHOOSE YOUR PLAN",
                      style: TextStyle(
                        fontSize: 22,
                        letterSpacing: 1.4,
                        color: CColors.inkColor,
                      ),
                    ),
                  ),

                  // Plans
                  ...packages.asMap().entries.map((entry) {
                    final index = entry.key;
                    final package = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: SubscriptionWidget(
                        title: package.storeProduct.title,
                        subtitle: package.storeProduct.description,
                        price: package.storeProduct.priceString,
                        isSelected: selectedIndex == index,
                        onTap: () => setState(() => selectedIndex = index),
                      ),
                    );
                  }),
                ],
              ),
            ),

            // Pinned subscribe button
            Container(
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
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ChunkyButton(
                        label: "Subscribe Now",
                        icon: Icons.bolt_rounded,
                        onTap: () {
                          if (selectedIndex >= 0 &&
                              selectedIndex < packages.length) {
                            controller.purchasePackage(packages[selectedIndex]);
                          } else {
                            Get.snackbar(
                              'Selection Required',
                              'Please select a subscription plan',
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Subscription will automatically renew. Cancel anytime through your app store settings.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 0.4,
                          color: CColors.inkSoftColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildBenefitRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: CColors.greenGradient),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: CColors.inkColor, width: 2),
            ),
            child: Icon(icon, color: CColors.inkColor, size: 19),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text.toUpperCase(),
              style: const TextStyle(
                fontSize: 18,
                letterSpacing: 0.8,
                color: CColors.inkColor,
              ),
            ),
          ),
          const Icon(Icons.check_rounded,
              color: CColors.switchOnColor, size: 24),
        ],
      ),
    );
  }
}

/// Centered icon + message + button, used for the subscribed and empty states.
class _StatusView extends StatelessWidget {
  final IconData icon;
  final List<Color> iconGradient;
  final String title;
  final String message;
  final String buttonLabel;
  final IconData buttonIcon;
  final VoidCallback onButtonTap;

  const _StatusView({
    required this.icon,
    required this.iconGradient,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.buttonIcon,
    required this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: iconGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                border: Border.all(color: CColors.inkColor, width: 3.5),
                boxShadow: CColors.stickerShadow(6),
              ),
              child: Icon(icon, size: 64, color: CColors.inkColor),
            ),
            const SizedBox(height: 26),
            Text(
              title.toUpperCase(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 30,
                letterSpacing: 1.2,
                color: CColors.inkColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                letterSpacing: 0.6,
                height: 1.35,
                color: CColors.inkSoftColor,
              ),
            ),
            const SizedBox(height: 30),
            ChunkyButton(
              label: buttonLabel,
              icon: buttonIcon,
              onTap: onButtonTap,
            ),
          ],
        ),
      ),
    );
  }
}

class SubscriptionWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final bool isSelected;
  final VoidCallback onTap;

  const SubscriptionWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? CColors.whiteColor : CColors.inkColor;

    return Semantics(
      selected: isSelected,
      button: true,
      child: Tappable(
        pressedScale: 0.97,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
          decoration: BoxDecoration(
            color: isSelected ? CColors.inkColor : CColors.whiteColor,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: CColors.inkColor, width: 2.5),
            boxShadow: CColors.stickerShadow(isSelected ? 5 : 3),
          ),
          child: Row(
            children: [
              // Radio indicator
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? _gold : CColors.whiteColor,
                  border: Border.all(
                    color: isSelected ? _gold : CColors.inkColor,
                    width: 2.5,
                  ),
                ),
                child: isSelected
                    ? const Icon(Icons.check_rounded,
                        size: 18, color: CColors.inkColor)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          TextStyle(fontSize: 20, letterSpacing: 1, color: fg),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: 0.4,
                        color: isSelected
                            ? const Color(0xFFCFC8E6)
                            : CColors.inkSoftColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: isSelected ? _gold : CColors.inkColor,
                ),
                child: Text(
                  price,
                  style: TextStyle(
                    fontSize: 18,
                    letterSpacing: 0.6,
                    color: isSelected ? CColors.inkColor : _gold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
