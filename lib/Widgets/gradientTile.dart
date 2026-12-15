import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';
import 'package:pranks/Widgets/tappable.dart';

/// Shared sticker-style gradient card used across the home and category grids.
class GradientTile extends StatelessWidget {
  final String image;
  final List<Color> gradient;
  final VoidCallback onTap;
  final double imageScale;
  final BoxFit imageFit;
  final bool isLocked;
  final String? label;

  const GradientTile({
    super.key,
    required this.image,
    required this.gradient,
    required this.onTap,
    this.imageScale = 1.0,
    this.imageFit = BoxFit.contain,
    this.isLocked = false,
    this.label,
  });

  static const double _radius = 26;

  @override
  Widget build(BuildContext context) {
    return Tappable(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(_radius),
          border: Border.all(color: CColors.inkColor, width: 2.5),
          boxShadow: CColors.stickerShadow(5),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_radius - 2.5),
          child: Stack(
            children: [
              // Glossy highlight blobs
              Positioned(
                top: -40,
                left: -40,
                child: _blob(130, 0.22),
              ),
              Positioned(
                bottom: -25,
                right: -25,
                child: _blob(80, 0.12),
              ),
              if (isLocked)
                Positioned.fill(
                  child: ColoredBox(
                    color: CColors.inkColor.withValues(alpha: 0.15),
                  ),
                ),
              Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                          12, 14, 12, label == null ? 14 : 4),
                      child: Center(
                        child: Transform.scale(
                          scale: imageScale,
                          child: Image.asset(image, fit: imageFit),
                        ),
                      ),
                    ),
                  ),
                  if (label != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 4),
                        decoration: BoxDecoration(
                          color: CColors.whiteColor,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: CColors.inkColor, width: 2),
                        ),
                        child: Text(
                          label!.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            letterSpacing: 1,
                            color: CColors.inkColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (isLocked)
                const Positioned(top: 10, right: 10, child: _ProBadge()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blob(double size, double opacity) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CColors.whiteColor.withValues(alpha: opacity),
        ),
      );
}

class _ProBadge extends StatelessWidget {
  const _ProBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: CColors.inkColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFC83D), width: 1.5),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_rounded, size: 13, color: Color(0xFFFFC83D)),
          SizedBox(width: 3),
          Text(
            "PRO",
            style: TextStyle(
              color: Color(0xFFFFC83D),
              fontSize: 13,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
