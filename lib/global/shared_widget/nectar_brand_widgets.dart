import 'package:flutter/material.dart';

import '../theme/nectar_colors.dart';

/// Brand carrot mark matching the two-part vector in the Figma UI.
class NectarCarrotLogo extends StatelessWidget {
  const NectarCarrotLogo({
    super.key,
    this.size = 48,
    this.monochromeColor,
  });

  final double size;
  final Color? monochromeColor;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 1.15),
      painter: _CarrotPainter(
        leafColor: monochromeColor ?? NectarColors.primaryGreen,
        bodyColor: monochromeColor ?? NectarColors.carrotOrange,
      ),
    );
  }
}

class _CarrotPainter extends CustomPainter {
  _CarrotPainter({
    required this.leafColor,
    required this.bodyColor,
  });

  final Color leafColor;
  final Color bodyColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final leafPaint = Paint()
      ..color = leafColor
      ..style = PaintingStyle.fill;

    // Two-lobed sprout leaf at top right
    final leafPath = Path()
      ..moveTo(w * 0.56, h * 0.27)
      ..cubicTo(w * 0.52, h * 0.08, w * 0.72, h * 0.0, w * 0.88, h * 0.08)
      ..cubicTo(w * 0.86, h * 0.24, w * 0.72, h * 0.31, w * 0.56, h * 0.27)
      ..close();
    canvas.drawPath(leafPath, leafPaint);

    final smallLeafPath = Path()
      ..moveTo(w * 0.53, h * 0.27)
      ..cubicTo(w * 0.43, h * 0.14, w * 0.30, h * 0.14, w * 0.26, h * 0.23)
      ..cubicTo(w * 0.34, h * 0.31, w * 0.45, h * 0.31, w * 0.53, h * 0.27)
      ..close();
    canvas.drawPath(smallLeafPath, leafPaint);

    final bodyPaint = Paint()
      ..color = bodyColor
      ..style = PaintingStyle.fill;

    // Tapered curved carrot body
    final bodyPath = Path()
      ..moveTo(w * 0.48, h * 0.28)
      ..cubicTo(w * 0.72, h * 0.28, w * 0.78, h * 0.48, w * 0.62, h * 0.68)
      ..cubicTo(w * 0.49, h * 0.84, w * 0.30, h * 0.96, w * 0.18, h * 0.98)
      ..cubicTo(w * 0.14, h * 0.98, w * 0.12, h * 0.94, h * 0.16, h * 0.86)
      ..cubicTo(w * 0.22, h * 0.72, w * 0.24, h * 0.46, w * 0.34, h * 0.34)
      ..cubicTo(w * 0.39, h * 0.29, w * 0.43, h * 0.28, w * 0.48, h * 0.28)
      ..close();
    canvas.drawPath(bodyPath, bodyPaint);
  }

  @override
  bool shouldRepaint(covariant _CarrotPainter oldDelegate) =>
      oldDelegate.leafColor != leafColor || oldDelegate.bodyColor != bodyColor;
}

/// Crisp white Google 'G' mark used on the Sign-In Google CTA button.
class GoogleGIcon extends StatelessWidget {
  const GoogleGIcon({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GoogleGPainter(),
    );
  }
}

class _GoogleGPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.38;
    final strokeWidth = size.width * 0.2;

    final arcPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // 315-degree open circle for the 'G'
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0.15,
      5.15,
      false,
      arcPaint,
    );

    final barPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Horizontal bar of 'G'
    canvas.drawRect(
      Rect.fromLTWH(
        center.dx - strokeWidth * 0.1,
        center.dy - strokeWidth * 0.45,
        radius + strokeWidth * 0.55,
        strokeWidth * 0.9,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Crisp Facebook 'f' glyph used on the Sign-In Facebook CTA button.
class FacebookFIcon extends StatelessWidget {
  const FacebookFIcon({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Text(
          'f',
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 1.05,
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}

/// Flag badge widget for phone dial code selector (+880 / +91).
class CountryFlagBadge extends StatelessWidget {
  const CountryFlagBadge({
    super.key,
    required this.dialCode,
  });

  final String dialCode;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        width: 34,
        height: 24,
        child: dialCode == '+91'
            ? Column(
                children: [
                  Expanded(child: Container(color: const Color(0xFFFF9933))),
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: Center(
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF000080),
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: Container(color: const Color(0xFF138808))),
                ],
              )
            : CustomPaint(
                painter: _BangladeshFlagPainter(),
              ),
      ),
    );
  }
}

class _BangladeshFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF006A4E),
    );
    canvas.drawCircle(
      Offset(size.width * 0.45, size.height * 0.5),
      size.height * 0.3,
      Paint()..color = const Color(0xFFF42A41),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
