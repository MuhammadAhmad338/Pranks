import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/tappable.dart';

/// Round, outlined icon button with a hard shadow (back, settings, etc.).
class StickerButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color color;
  final String? tooltip;

  const StickerButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 42,
    this.color = CColors.whiteColor,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final button = Tappable(
      pressedScale: 0.88,
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: CColors.inkColor, width: 2.5),
          boxShadow: CColors.stickerShadow(3),
        ),
        child: Icon(icon, color: CColors.inkColor, size: size * 0.55),
      ),
    );

    return Semantics(
      button: true,
      label: tooltip,
      child:
          tooltip == null ? button : Tooltip(message: tooltip!, child: button),
    );
  }
}
