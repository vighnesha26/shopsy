import 'package:flutter/material.dart';

/// Displays either a local image asset or a clean vector grocery illustration
/// based on [artworkKey], ensuring every product card renders cleanly offline.
class GroceryProductArtwork extends StatelessWidget {
  const GroceryProductArtwork({
    super.key,
    required this.imageString,
    this.artworkKey,
    this.height = 82,
    this.width = 104,
  });

  final String imageString;
  final String? artworkKey;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    if (artworkKey == null || artworkKey!.isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          imageString,
          width: width,
          height: height,
          fit: BoxFit.cover,
        ),
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _ProduceIllustrationPainter(artworkKey!),
      ),
    );
  }
}

class _ProduceIllustrationPainter extends CustomPainter {
  _ProduceIllustrationPainter(this.key);

  final String key;

  @override
  void paint(Canvas canvas, Size size) {
    switch (key) {
      case 'bananas':
        _drawBananas(canvas, size);
      case 'apple':
        _drawApple(canvas, size);
      case 'pepper':
        _drawPepper(canvas, size);
      case 'ginger':
        _drawGinger(canvas, size);
      case 'beef':
        _drawBeef(canvas, size);
      case 'chicken':
        _drawChicken(canvas, size);
      case 'pulses':
        _drawPulses(canvas, size);
      case 'oil_ghee':
        _drawOilBottle(canvas, size);
      case 'bakery':
        _drawBakery(canvas, size);
      case 'eggs_red':
        _drawEggs(canvas, size, isWhite: false);
      case 'eggs_white':
        _drawEggs(canvas, size, isWhite: true);
      case 'beverages':
        _drawBeverage(canvas, size);
      case 'noodles':
        _drawNoodles(canvas, size);
      case 'mayo':
        _drawMayo(canvas, size);
      default:
        _drawApple(canvas, size);
    }
  }

  void _drawBananas(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final yellowDark = Paint()..color = const Color(0xFFF2C94C);
    final yellowMain = Paint()..color = const Color(0xFFFFE14D);
    final tipPaint = Paint()..color = const Color(0xFF7B5E34);

    final back = Path()
      ..moveTo(w * 0.20, h * 0.62)
      ..quadraticBezierTo(w * 0.50, h * 0.90, w * 0.85, h * 0.42)
      ..quadraticBezierTo(w * 0.65, h * 0.68, w * 0.25, h * 0.50)
      ..close();
    canvas.drawPath(back, yellowDark);

    final front = Path()
      ..moveTo(w * 0.14, h * 0.48)
      ..quadraticBezierTo(w * 0.46, h * 0.88, w * 0.84, h * 0.30)
      ..quadraticBezierTo(w * 0.80, h * 0.22, w * 0.72, h * 0.26)
      ..quadraticBezierTo(w * 0.48, h * 0.64, w * 0.20, h * 0.38)
      ..close();
    canvas.drawPath(front, yellowMain);

    canvas.drawCircle(Offset(w * 0.80, h * 0.26), w * 0.04, tipPaint);
  }

  void _drawApple(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFF6B5B), Color(0xFFD92B2B)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final apple = Path()
      ..moveTo(w * 0.50, h * 0.28)
      ..cubicTo(w * 0.72, h * 0.18, w * 0.86, h * 0.38, w * 0.78, h * 0.68)
      ..cubicTo(w * 0.72, h * 0.88, w * 0.56, h * 0.90, w * 0.50, h * 0.84)
      ..cubicTo(w * 0.44, h * 0.90, w * 0.28, h * 0.88, w * 0.22, h * 0.68)
      ..cubicTo(w * 0.14, h * 0.38, w * 0.28, h * 0.18, w * 0.50, h * 0.28)
      ..close();
    canvas.drawPath(apple, bodyPaint);

    canvas.drawOval(
      Rect.fromLTWH(w * 0.30, h * 0.36, w * 0.10, h * 0.22),
      Paint()..color = Colors.white.withValues(alpha: 0.28),
    );

    canvas.drawLine(
      Offset(w * 0.50, h * 0.28),
      Offset(w * 0.54, h * 0.14),
      Paint()
        ..color = const Color(0xFF6B4423)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    final leaf = Path()
      ..moveTo(w * 0.52, h * 0.20)
      ..quadraticBezierTo(w * 0.68, h * 0.08, w * 0.70, h * 0.22)
      ..quadraticBezierTo(w * 0.60, h * 0.26, w * 0.52, h * 0.20)
      ..close();
    canvas.drawPath(leaf, Paint()..color = const Color(0xFF53B175));
  }

  void _drawPepper(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final red = Paint()..color = const Color(0xFFE53935);
    final redHighlight = Paint()..color = const Color(0xFFFF6F60);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.26, w * 0.24, h * 0.58),
        const Radius.circular(18),
      ),
      red,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.50, h * 0.26, w * 0.24, h * 0.58),
        const Radius.circular(18),
      ),
      red,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.24, w * 0.28, h * 0.62),
        const Radius.circular(20),
      ),
      redHighlight,
    );

    final stem = Path()
      ..moveTo(w * 0.44, h * 0.26)
      ..lineTo(w * 0.56, h * 0.26)
      ..lineTo(w * 0.53, h * 0.12)
      ..lineTo(w * 0.47, h * 0.12)
      ..close();
    canvas.drawPath(stem, Paint()..color = const Color(0xFF43A047));
  }

  void _drawGinger(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final skin = Paint()..color = const Color(0xFFD7A86E);
    final shade = Paint()..color = const Color(0xFFC18C4E);

    canvas.drawOval(
      Rect.fromLTWH(w * 0.20, h * 0.38, w * 0.54, h * 0.34),
      skin,
    );
    canvas.drawOval(
      Rect.fromLTWH(w * 0.48, h * 0.22, w * 0.24, h * 0.28),
      shade,
    );
    canvas.drawOval(
      Rect.fromLTWH(w * 0.58, h * 0.46, w * 0.26, h * 0.28),
      skin,
    );
  }

  void _drawBeef(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final meat = Paint()..color = const Color(0xFFC94A4A);
    final fat = Paint()..color = const Color(0xFFFDECEC);
    final bone = Paint()..color = const Color(0xFFFFF5E4);

    final steak = Path()
      ..moveTo(w * 0.20, h * 0.45)
      ..cubicTo(w * 0.24, h * 0.24, w * 0.72, h * 0.22, w * 0.80, h * 0.46)
      ..cubicTo(w * 0.86, h * 0.70, w * 0.56, h * 0.82, w * 0.30, h * 0.74)
      ..cubicTo(w * 0.16, h * 0.68, w * 0.16, h * 0.56, w * 0.20, h * 0.45)
      ..close();
    canvas.drawPath(steak, meat);

    canvas.drawCircle(Offset(w * 0.42, h * 0.50), w * 0.09, fat);
    canvas.drawCircle(Offset(w * 0.42, h * 0.50), w * 0.055, bone);
    canvas.drawLine(
      Offset(w * 0.54, h * 0.44),
      Offset(w * 0.68, h * 0.58),
      fat
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke,
    );
  }

  void _drawChicken(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final skin = Paint()..color = const Color(0xFFF3B88C);
    final bone = Paint()..color = const Color(0xFFFFF3E0);

    canvas.drawOval(
      Rect.fromLTWH(w * 0.22, h * 0.32, w * 0.46, h * 0.38),
      skin,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.56, h * 0.44, w * 0.24, h * 0.12),
        const Radius.circular(6),
      ),
      bone,
    );
    canvas.drawCircle(Offset(w * 0.78, h * 0.46), w * 0.05, bone);
    canvas.drawCircle(Offset(w * 0.78, h * 0.54), w * 0.05, bone);
  }

  void _drawPulses(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bowl = Paint()..color = const Color(0xFFE07A38);
    final lentil = Paint()..color = const Color(0xFFF5A623);
    final greenLentil = Paint()..color = const Color(0xFF7CB342);

    canvas.drawOval(
      Rect.fromLTWH(w * 0.20, h * 0.24, w * 0.60, h * 0.36),
      lentil,
    );
    final bowlPath = Path()
      ..moveTo(w * 0.16, h * 0.44)
      ..quadraticBezierTo(w * 0.50, h * 0.92, w * 0.84, h * 0.44)
      ..close();
    canvas.drawPath(bowlPath, bowl);

    canvas.drawCircle(Offset(w * 0.38, h * 0.36), w * 0.04, greenLentil);
    canvas.drawCircle(Offset(w * 0.54, h * 0.32), w * 0.035, greenLentil);
    canvas.drawCircle(
      Offset(w * 0.62, h * 0.38),
      w * 0.03,
      Paint()..color = Colors.white.withValues(alpha: 0.5),
    );
  }

  void _drawOilBottle(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bottle = Paint()..color = const Color(0xFFF7C948);
    final cap = Paint()..color = const Color(0xFFE67E22);
    final label = Paint()..color = const Color(0xFFFFF8E1);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.32, h * 0.32, w * 0.36, h * 0.56),
        const Radius.circular(12),
      ),
      bottle,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.42, h * 0.16, w * 0.16, h * 0.18),
        const Radius.circular(4),
      ),
      bottle,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.40, h * 0.11, w * 0.20, h * 0.07),
        const Radius.circular(3),
      ),
      cap,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.48, w * 0.28, h * 0.24),
        const Radius.circular(6),
      ),
      label,
    );
  }

  void _drawBakery(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final crust = Paint()..color = const Color(0xFFD98E4E);
    final highlight = Paint()..color = const Color(0xFFF2B978);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.38, w * 0.64, h * 0.42),
        const Radius.circular(18),
      ),
      crust,
    );
    canvas.drawOval(
      Rect.fromLTWH(w * 0.24, h * 0.28, w * 0.52, h * 0.30),
      highlight,
    );
  }

  void _drawEggs(Canvas canvas, Size size, {required bool isWhite}) {
    final w = size.width;
    final h = size.height;

    final main = Paint()
      ..color = isWhite ? const Color(0xFFF7F4EE) : const Color(0xFFD89A6C);
    final back = Paint()
      ..color = isWhite ? const Color(0xFFE7E2D8) : const Color(0xFFC28255);
    final border = Paint()
      ..color = const Color(0xFFBCAAA4).withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final backRect = Rect.fromLTWH(w * 0.42, h * 0.22, w * 0.34, h * 0.54);
    canvas.drawOval(backRect, back);
    canvas.drawOval(backRect, border);

    final frontRect = Rect.fromLTWH(w * 0.24, h * 0.30, w * 0.36, h * 0.56);
    canvas.drawOval(frontRect, main);
    canvas.drawOval(frontRect, border);
  }

  void _drawBeverage(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final can = Paint()..color = const Color(0xFF4BA3E3);
    final top = Paint()..color = const Color(0xFFE0E6ED);
    final stripe = Paint()..color = const Color(0xFFFFFFFF).withValues(alpha: 0.45);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.20, w * 0.40, h * 0.66),
        const Radius.circular(10),
      ),
      can,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.32, h * 0.16, w * 0.36, h * 0.08),
        const Radius.circular(4),
      ),
      top,
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.36, h * 0.30, w * 0.06, h * 0.46),
      stripe,
    );
  }

  void _drawNoodles(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final pack = Paint()..color = const Color(0xFFE65100);
    final inner = Paint()..color = const Color(0xFFFFCA28);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.20, w * 0.52, h * 0.66),
        const Radius.circular(10),
      ),
      pack,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.34, w * 0.40, h * 0.32),
        const Radius.circular(8),
      ),
      inner,
    );
  }

  void _drawMayo(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final jar = Paint()..color = const Color(0xFFFAF6EB);
    final cap = Paint()..color = const Color(0xFF2E7D32);
    final label = Paint()..color = const Color(0xFF66BB6A);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.26, w * 0.40, h * 0.60),
        const Radius.circular(14),
      ),
      jar,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.34, h * 0.16, w * 0.32, h * 0.12),
        const Radius.circular(4),
      ),
      cap,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.33, h * 0.42, w * 0.34, h * 0.28),
        const Radius.circular(6),
      ),
      label,
    );
  }

  @override
  bool shouldRepaint(covariant _ProduceIllustrationPainter oldDelegate) =>
      oldDelegate.key != key;
}
