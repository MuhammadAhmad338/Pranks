import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';

/// The app icon as a rounded, outlined sticker tile.
class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.25;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: CColors.inkColor, width: 3.5),
        boxShadow: CColors.stickerShadow(6),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 3.5),
        child: Image.asset("assets/images/pranksounds.png", fit: BoxFit.cover),
      ),
    );
  }
}
