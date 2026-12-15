import 'package:pranks/Utils/ccolors.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Widgets/tappable.dart';

/// Small selectable sound chip shown in the strip at the bottom of the player.
class PrankContainerWidget extends StatelessWidget {
  final String label;
  final String image;
  final bool isSelected;
  final VoidCallback onTap;
  final List<Color> colors;

  const PrankContainerWidget(
      {super.key,
      required this.label,
      required this.image,
      required this.isSelected,
      required this.onTap,
      required this.colors});

  @override
  Widget build(BuildContext context) {
    return Tappable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: 84,
        height: 84,
        transform: Matrix4.translationValues(0, isSelected ? -4 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: isSelected
                ? CColors.inkColor
                : CColors.inkColor.withValues(alpha: 0.25),
            width: isSelected ? 3 : 2,
          ),
          boxShadow: isSelected ? CColors.stickerShadow(5) : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: Stack(
            children: [
              Positioned(
                top: -18,
                left: -18,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: CColors.whiteColor.withValues(alpha: 0.25),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(6),
                child: Center(
                  child: Image.asset(image, fit: BoxFit.contain),
                ),
              ),
              Positioned(
                bottom: 5,
                right: 6,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: CColors.inkColor
                        .withValues(alpha: isSelected ? 0.9 : 0.55),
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
