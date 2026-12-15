import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/const.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Widgets/gradientTile.dart';
import 'package:pranks/Widgets/tappable.dart';
import 'package:pranks/Model/CarousalDataModel.dart';
import 'package:pranks/View/Prank/View/prankView.dart';
import 'package:pranks/View/Subscription/View/subscription.dart';
import 'package:pranks/Controller/subscriptionController.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SubscriptionController subscriptionController =
      Get.find<SubscriptionController>();

  final List<CarouselItemModel> carouselData = [
    CarouselItemModel(
      label: 'Burp Sound',
      image: 'assets/images/burp1.png',
      audioUrls: burpAudioUrls,
      images: burpimages,
      gradient: CColors.purpleGradient,
    ),
    CarouselItemModel(
      label: 'Gun Sound',
      image: 'assets/images/machinegun1.png',
      audioUrls: machinegunsounds,
      images: machinegunimages,
      gradient: CColors.orangeGradient,
    ),
    CarouselItemModel(
      label: 'DoorBell Sound',
      image: 'assets/images/bell11.png',
      audioUrls: doorbellAudioUrls,
      images: doorbellimages,
      gradient: CColors.pinkGradient,
    ),
    CarouselItemModel(
      label: 'Fart Sound',
      image: 'assets/images/fart1.png',
      audioUrls: fartAudioUrls,
      images: fartimages,
      gradient: CColors.greenGradient,
    ),
    CarouselItemModel(
      label: 'Truck Sound',
      image: 'assets/images/truck4.png',
      audioUrls: trucksounds,
      images: truckimages,
      gradient: CColors.yellowGradient,
    ),
    CarouselItemModel(
      label: 'Horn Sound',
      image: 'assets/images/horn6.png',
      audioUrls: hornsounds,
      images: hornimages,
      gradient: CColors.redGradient,
    ),
    CarouselItemModel(
      label: 'Hair Dryer',
      image: 'assets/images/hairdryer1.png',
      audioUrls: hairdryersounds,
      images: hairdryerimages,
      gradient: CColors.blueGradient,
    ),
    CarouselItemModel(
      label: 'Scissors Sound',
      image: 'assets/images/scissors1.png',
      audioUrls: scissorssounds,
      images: scissorimages,
      gradient: CColors.greenGradient,
    ),
    CarouselItemModel(
      label: 'Glass Sound',
      image: 'assets/images/glass1.png',
      audioUrls: glasssounds,
      images: glassimages,
      gradient: CColors.yellowGradient,
    ),
    CarouselItemModel(
      label: 'Piano Sound',
      image: 'assets/images/piano1.png',
      audioUrls: pianosounds,
      images: pianoimages,
      gradient: CColors.pinkGradient,
    ),
    CarouselItemModel(
      label: 'Tazer Sound',
      image: 'assets/images/tazer1.png',
      audioUrls: tazersounds,
      images: tazerimages,
      gradient: CColors.blueGradient,
    ),
  ];

  // Helper method to determine if an icon needs special sizing
  double getIconScale(String label) {
    // Increase size for specific icons
    if (label == 'Burp Sound' ||
        label == 'DoorBell Sound' ||
        label == 'Fart Sound') {
      return 1.8; // 40% larger than standard
    }
    return 0.9; // Standard size for other icons
  }

  void _onPrankTapped(CarouselItemModel item) {
    if (subscriptionController.isPrankLocked(item.label)) {
      Get.snackbar(
        'Premium Prank',
        '${item.label} is a premium sound. Upgrade to unlock all sounds!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.black87,
        colorText: Colors.amber,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 3),
      );
      Get.to(() => const SubscriptionPage());
    } else {
      Get.to(() => PrankScreen(item: item));
    }
  }

  String _displayLabel(String label) =>
      label.replaceAll(RegExp(r'\s*Sound$'), '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Pranks"),
      body: Obx(() {
        final hasPremium = subscriptionController.hasPremium.value;

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "PICK YOUR PRANK!",
                      style: TextStyle(
                        fontSize: 34,
                        letterSpacing: 1.5,
                        color: CColors.inkColor,
                      ),
                    ),
                    Text(
                      "${carouselData.length} hilarious sound packs. Tap one to start.",
                      style: const TextStyle(
                        fontSize: 16,
                        letterSpacing: 0.6,
                        color: CColors.inkSoftColor,
                      ),
                    ),
                    if (!hasPremium) ...[
                      const SizedBox(height: 16),
                      _PremiumBanner(
                        onTap: () => Get.to(() => const SubscriptionPage()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.86,
                ),
                delegate: SliverChildBuilderDelegate(
                  childCount: carouselData.length,
                  (context, index) {
                    final item = carouselData[index];
                    return _PopIn(
                      index: index,
                      child: GradientTile(
                        image: item.image,
                        gradient: item.gradient,
                        imageScale: getIconScale(item.label),
                        isLocked:
                            subscriptionController.isPrankLocked(item.label),
                        label: _displayLabel(item.label),
                        onTap: () => _onPrankTapped(item),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

/// Dark call-to-action card that sends free users to the paywall.
class _PremiumBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _PremiumBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tappable(
      pressedScale: 0.97,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D2748), CColors.inkColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: CColors.inkColor, width: 2.5),
          boxShadow: CColors.stickerShadow(4),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: CColors.yellowGradient),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.workspace_premium_rounded,
                  color: CColors.inkColor, size: 28),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "GO PREMIUM",
                    style: TextStyle(
                      fontSize: 22,
                      letterSpacing: 1.2,
                      color: Color(0xFFFFC83D),
                    ),
                  ),
                  Text(
                    "Unlock every prank sound, no limits",
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 0.5,
                      color: Color(0xFFCFC8E6),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Color(0xFFFFC83D),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward_rounded,
                  color: CColors.inkColor, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

/// Staggered scale + fade entrance for grid tiles.
class _PopIn extends StatelessWidget {
  final int index;
  final Widget child;
  const _PopIn({required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    final delay = (index * 0.06).clamp(0.0, 0.6);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Interval(delay, 1, curve: Curves.easeOutBack),
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.scale(scale: 0.7 + 0.3 * t, child: child),
      ),
    );
  }
}
