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
      appBar: CustomAppBar(title: item.label),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemCount: item.images.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: GradientTile(
                image: item.images[index],
                gradient: item.gradient,
                imageFit: BoxFit.cover,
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
              ),
            );
          },
        ),
      ),
    );
  }
}

