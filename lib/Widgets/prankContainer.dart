import 'package:pranks/Utils/ccolors.dart';
import 'package:flutter/material.dart';
import 'package:pranks/Utils/const.dart';
import 'package:pranks/Widgets/tappable.dart';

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
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(colors: colors),
              border: Border.all(
                color: isSelected
                    ? CColors.blackColor.withValues(alpha: 0.4)
                    : Colors.transparent,
                width: isSelected ? 5 : 0,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: colors.last.withValues(alpha: 0.5),
                        offset: const Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Image.asset(
                image,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 5,
            left: 0,
            child: Image.asset(
              glare, // Replace with your image path
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }
}
