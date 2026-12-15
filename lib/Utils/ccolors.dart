import 'package:flutter/material.dart';

class CColors {
  CColors._();

  static const whiteColor = Color(0xFFFFFFFF);
  static const blackColor = Color(0xFF000000);
  static const greenColor = Color(0xFF4CAF50);
  static const yellowColor = Color(0xFFFFC95C);
  static const orangeColor = Color(0xFFFFCE55);
  static const greyLightColor = Color(0xFFEEEEEE);
  static const transparentColor = Color(0x00000000);
  static const purpleAccentColor = Color(0xFF6A1B9A);

  /// Warm paper background used behind every screen.
  static const creamColor = Color(0xFFFFF6E3);

  /// Soft black used for outlines, text and hard "sticker" shadows.
  static const inkColor = Color(0xFF1E1B2E);

  /// Muted text on cream backgrounds.
  static const inkSoftColor = Color(0xFF6B6578);

  static const switchOnColor = Color(0xFF22C55E);

  static const greenGradient = [Color(0xFF3EDDB0), Color(0xFF119C7A)];
  static const yellowGradient = [Color(0xFFFFE38F), Color(0xFFFFBC3B)];
  static const purpleGradient = [Color(0xFF9C7BFF), Color(0xFF5B3FC4)];
  static const pinkGradient = [Color(0xFFFF9BCB), Color(0xFFE0337F)];
  static const orangeGradient = [Color(0xFFFFB37A), Color(0xFFFF6A3D)];
  static const blueGradient = [Color(0xFF7FD3FF), Color(0xFF2F80ED)];
  static const redGradient = [Color(0xFFFF8A8A), Color(0xFFE53949)];

  /// Hard, un-blurred drop shadow that gives cards a cartoon sticker feel.
  static List<BoxShadow> stickerShadow([double depth = 5]) => [
        BoxShadow(color: inkColor, offset: Offset(0, depth)),
      ];
}
