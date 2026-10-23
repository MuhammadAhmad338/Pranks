import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/tappable.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Controller/subscriptionController.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final SubscriptionController controller = Get.put(SubscriptionController());
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Premium Access",
        showSettingsIcon: false,
        trailingActions: [
          TextButton(
            onPressed: () {
              controller.restorePurchases();
              Get.snackbar(
                'Restoring Purchases',
                'Checking for previous purchases...',
                duration: const Duration(seconds: 2),
              );
            },
            child: const Text(
              'Restore',
              style: TextStyle(
                color: CColors.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 7,
                    color: CColors.yellowColor,
                  )));
        }

        if (controller.isSubscribed.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.shade100,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 64,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'You\'re a Premium Prankster!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'You have full access to all premium pranks and sound effects!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CColors.blackColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Continue Pranking',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        final currentOffering = controller.offerings.value?.current;
        if (currentOffering == null ||
            currentOffering.availablePackages.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.workspace_premium_outlined,
                    size: 64,
                    color: Colors.amber,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No Subscription Packages Available',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: CColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Please make sure your Google Play / RevenueCat products and offerings are configured and active.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => controller.initPurchases(),
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text(
                      'Retry',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CColors.blackColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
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
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Unlock All Premium Pranks",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        color: CColors.blackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Benefits section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Premium Benefits:",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildBenefitRow(
                            Icons.lock_open,
                            "Unlock all premium prank sounds",
                          ),
                          _buildBenefitRow(
                            Icons.block,
                            "No advertisements",
                          ),
                          _buildBenefitRow(
                            Icons.new_releases,
                            "Early access to new pranks",
                          ),
                          _buildBenefitRow(
                            Icons.refresh,
                            "Regular content updates",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Subscription options
                    ...currentOffering.availablePackages
                        .asMap()
                        .entries
                        .map((entry) {
                      final index = entry.key;
                      final package = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SubscriptionWidget(
                          title: package.storeProduct.title,
                          subtitle: package.storeProduct.description,
                          price: package.storeProduct.priceString,
                          isSelected: selectedIndex == index,
                          onTap: () => setState(() => selectedIndex = index),
                        ),
                      );
                    }),

                    const SizedBox(height: 20),

                    // Subscribe button
                    Tappable(
                      onTap: () {
                        if (selectedIndex >= 0 &&
                            selectedIndex <
                                currentOffering.availablePackages.length) {
                          final package =
                              currentOffering.availablePackages[selectedIndex];
                          controller.purchasePackage(package);
                        } else {
                          Get.snackbar(
                            'Selection Required',
                            'Please select a subscription plan',
                            backgroundColor: Colors.red.shade100,
                          );
                        }
                      },
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: CColors.blackColor,
                          borderRadius: BorderRadius.circular(32),
                          border:
                              Border.all(color: CColors.blackColor, width: 2.0),
                        ),
                        child: const Center(
                          child: Text(
                            "Subscribe Now",
                            style: TextStyle(
                              fontSize: 22,
                              letterSpacing: 2,
                              color: CColors.whiteColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Terms text
                    const Text(
                      "Subscription will automatically renew. Cancel anytime through your app store settings.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildBenefitRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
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
    return Tappable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? CColors.blackColor : CColors.yellowColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: CColors.blackColor, width: 2.0),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color:
                          isSelected ? CColors.whiteColor : CColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color:
                          isSelected ? CColors.whiteColor : CColors.blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                color: isSelected ? CColors.whiteColor : CColors.blackColor,
              ),
              child: Text(
                price,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? CColors.blackColor : CColors.whiteColor,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
