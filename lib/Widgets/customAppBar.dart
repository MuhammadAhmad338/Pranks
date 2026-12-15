import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Utils/ccolors.dart';
import 'package:pranks/Widgets/stickerButton.dart';
import '../View/Settings/View/Settings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showSettingsIcon;
  final List<Widget> trailingActions;
  final List<Color> gradient;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showSettingsIcon = true,
    this.trailingActions = const [],
    this.gradient = CColors.yellowGradient,
  });

  static const double _barHeight = 68;

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.canPop(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(28),
          ),
          boxShadow: CColors.stickerShadow(4),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(28),
          ),
          child: Stack(
            children: [
              // Decorative bubbles
              Positioned(
                top: -40,
                right: -20,
                child: _bubble(120, 0.22),
              ),
              Positioned(
                bottom: -30,
                left: 40,
                child: _bubble(70, 0.16),
              ),
              SafeArea(
                bottom: false,
                child: SizedBox(
                  height: _barHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: NavigationToolbar(
                      centerMiddle: true,
                      middleSpacing: 12,
                      leading: canPop
                          ? Center(
                              widthFactor: 1,
                              child: StickerButton(
                                icon: Icons.arrow_back_rounded,
                                tooltip: 'Back',
                                onTap: () => Navigator.of(context).pop(),
                              ),
                            )
                          : null,
                      middle: Text(
                        title.toUpperCase(),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 30,
                          letterSpacing: 1.5,
                          color: CColors.inkColor,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...trailingActions,
                          if (showSettingsIcon)
                            StickerButton(
                              icon: Icons.settings_rounded,
                              tooltip: 'Settings',
                              onTap: () => Get.to(() => const SettingsScreen()),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bubble(double size, double opacity) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CColors.whiteColor.withValues(alpha: opacity),
        ),
      );

  @override
  Size get preferredSize => const Size.fromHeight(_barHeight);
}
