import 'package:flutter/material.dart';
import 'package:pranks/Widgets/tappable.dart';

/// Shared gradient card used across the home, category, and details grids.
class GradientTile extends StatelessWidget {
  final String image;
  final List<Color> gradient;
  final VoidCallback onTap;
  final double imageScale;
  final BoxFit imageFit;

  const GradientTile({
    super.key,
    required this.image,
    required this.gradient,
    required this.onTap,
    this.imageScale = 1.0,
    this.imageFit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Tappable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: gradient.last.withValues(alpha: 0.35),
              offset: const Offset(0, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradient.reversed.toList(),
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Transform.scale(
                scale: imageScale,
                child: Image.asset(
                  image,
                  fit: imageFit,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
