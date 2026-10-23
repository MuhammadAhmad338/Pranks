import 'package:get/get.dart';
import '../Utils/ccolors.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/const.dart';
import '../View/Settings/View/Settings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showSettingsIcon;
  final List<Widget> trailingActions;
  const CustomAppBar({
    super.key,
    required this.title,
    this.showSettingsIcon = true,
    this.trailingActions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: CColors.yellowGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -10,
                left: -10,
                child: Opacity(
                  opacity: 0.6,
                  child: Image.asset(
                    "assets/images/appbarcloud.png",
                    width: 70,
                  ),
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: Image.asset(
                  backUrl,
                  height: 30,
                  width: 30,
                ),
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.of(context).pop();
                  } else {
                    Get.back();
                  }
                },
              )
            : null,
        actions: [
          if (showSettingsIcon)
            GestureDetector(
              onTap: () => Get.to(() => const SettingsScreen()),
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Image.asset(
                  "assets/images/settings.png",
                  height: 30,
                  width: 30,
                ),
              ),
            ),
          ...trailingActions,
        ],
        title: Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              color: CColors.blackColor,
              wordSpacing: 1,
              shadows: [
                                  Shadow(
                                    color: CColors.blackColor,
                                    offset: Offset(0, 2),
                                    blurRadius: 3,
                                  ),
                                ],
            )));
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
