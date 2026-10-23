import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/const.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Widgets/gradientTile.dart';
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
      gradient: CColors.yellowGradient,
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
      gradient: CColors.pinkGradient,
    ),
    CarouselItemModel(
      label: 'Hair Dryer',
      image: 'assets/images/hairdryer1.png',
      audioUrls: hairdryersounds,
      images: hairdryerimages,
      gradient: CColors.purpleGradient,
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
      gradient: CColors.purpleGradient,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Pranks"),
      body: Obx(() {
        // Trigger reactivity when hasPremium changes
        final _ = subscriptionController.hasPremium.value;

        return GridView.builder(
          padding: const EdgeInsets.all(8.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: carouselData.length,
          itemBuilder: (context, index) {
            final item = carouselData[index];
            final isLocked = subscriptionController.isPrankLocked(item.label);

            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: GradientTile(
                image: item.image,
                gradient: item.gradient,
                imageScale: getIconScale(item.label),
                isLocked: isLocked,
                onTap: () => _onPrankTapped(item),
              ),
            );
          },
        );
      }),
    );
  }
}

