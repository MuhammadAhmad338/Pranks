import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Model/CarousalDataModel.dart';
import 'package:pranks/View/PrankSounds/View/prankSounds.dart';
import 'package:pranks/Widgets/customAppBar.dart';
import 'package:pranks/Widgets/gradientTile.dart';
import 'package:pranks/Controller/subscriptionController.dart';
import 'package:pranks/View/Subscription/View/subscription.dart';

class PrankScreen extends StatelessWidget {
  final CarouselItemModel item;

  const PrankScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final subscriptionController = Get.find<SubscriptionController>();

    return Scaffold(
      appBar: CustomAppBar(title: item.label, gradient: item.gradient),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 22, 16, 32),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 20,
          childAspectRatio: 0.9,
        ),
        itemCount: item.images.length,
        itemBuilder: (context, index) {
          return GradientTile(
            image: item.images[index],
            gradient: item.gradient,
            imageFit: BoxFit.cover,
            label: "Sound ${index + 1}",
            onTap: () {
              if (subscriptionController.isPrankLocked(item.label)) {
                Get.snackbar(
                  'Premium Prank',
                  'Unlock premium to access ${item.label} sounds!',
                  snackPosition: SnackPosition.BOTTOM,
                );
                Get.to(() => const SubscriptionPage());
                return;
              }
              Get.to(() => PrankScreenView(
                    label: item.label,
                    audio: item.audioUrls[index],
                    images: item.images,
                    audios: item.audioUrls,
                    initialIndex: index,
                  ));
            },
          );
        },
      ),
    );
  }
}
