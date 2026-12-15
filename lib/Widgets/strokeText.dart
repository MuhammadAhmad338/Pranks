import 'package:flutter/material.dart';
import 'package:pranks/Utils/ccolors.dart';

/// Cartoon-style text: a coloured fill with a thick ink outline and a hard
/// drop shadow, matching the outlined illustrations used across the app.
class StrokeText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;
  final TextAlign textAlign;
  final double letterSpacing;

  const StrokeText(
    this.text, {
    super.key,
    this.fontSize = 32,
    this.fillColor = CColors.whiteColor,
    this.strokeColor = CColors.inkColor,
    this.strokeWidth = 5,
    this.textAlign = TextAlign.center,
    this.letterSpacing = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontSize: fontSize,
      letterSpacing: letterSpacing,
      height: 1.05,
    );

    return Stack(
      children: [
        // Hard shadow
        Transform.translate(
          offset: Offset(0, fontSize * 0.08),
          child: Text(
            text,
            textAlign: textAlign,
            style: base.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = strokeWidth
                ..strokeJoin = StrokeJoin.round
                ..color = strokeColor,
            ),
          ),
        ),
        // Outline
        Text(
          text,
          textAlign: textAlign,
          style: base.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.round
              ..color = strokeColor,
          ),
        ),
        // Fill
        Text(
          text,
          textAlign: textAlign,
          style: base.copyWith(color: fillColor),
        ),
      ],
    );
  }
}
