import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/tappable.dart';

/// Big pill-shaped call-to-action button with an ink outline and hard shadow.
class ChunkyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color textColor;
  final IconData? icon;
  final double height;

  const ChunkyButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = CColors.inkColor,
    this.textColor = const Color(0xFFFFC83D),
    this.icon,
    this.height = 58,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Tappable(
        pressedScale: 0.96,
        onTap: onTap,
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(height / 2),
            border: Border.all(color: CColors.inkColor, width: 2.5),
            boxShadow: CColors.stickerShadow(5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontSize: 24,
                  letterSpacing: 1.6,
                  color: textColor,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 10),
                Icon(icon, color: textColor, size: 26),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
