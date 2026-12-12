import 'package:flutter/material.dart';

/// Hanna Software Series — Bakery ka HD logo (app icon jaisa, series ka andaaz): mulberry background,
/// patli gold ring, gold "H" ke do sutoon, beech mein cream 2 manzila cake (mulberry frosting + mom batti).
/// Asal design: app_icon/hanna_bakery_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaBakeryLogo extends StatelessWidget {
  const HannaBakeryLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Berry chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFF29AC6).withValues(alpha: 0.35), blurRadius: size * 0.4),
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: size * 0.12, offset: Offset(0, size * 0.04)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(size: Size.square(size), painter: const _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  static const _frosting = Color(0xFFB23A76);

  Paint _vgrad(Rect r, List<Color> colors, [List<double>? stops]) => Paint()
    ..isAntiAlias = true
    ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors, stops: stops)
        .createShader(r);

  /// SVG ke saye jaisa (neeche 5, blur 6).
  void _shadow(Canvas canvas, RRect r) {
    canvas.drawRRect(
      r.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);
    const full = Rect.fromLTWH(0, 0, 512, 512);

    // Background: mulberry radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFF8E2C60), Color(0xFF561539), Color(0xFF2E0A1E)],
          stops: [0, 0.6, 1],
        ).createShader(full),
    );

    // Patli gold ring
    canvas.drawCircle(
      const Offset(256, 256),
      222,
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBE7A6), Color(0xFFE1B45A), Color(0xFFB98632), Color(0xFFF3D58C)],
          stops: [0, 0.45, 0.75, 1],
        ).createShader(const Rect.fromLTWH(34, 34, 444, 444)),
    );

    // Gold "H" sutoon
    final left = RRect.fromRectAndRadius(const Rect.fromLTWH(136, 124, 60, 264), const Radius.circular(30));
    final right = RRect.fromRectAndRadius(const Rect.fromLTWH(316, 124, 60, 264), const Radius.circular(30));
    const goldV = [Color(0xFFFCEBB3), Color(0xFFDDAE52), Color(0xFFA9772A)];
    _shadow(canvas, left);
    _shadow(canvas, right);
    canvas.drawRRect(left, _vgrad(left.outerRect, goldV, const [0, 0.5, 1]));
    canvas.drawRRect(right, _vgrad(right.outerRect, goldV, const [0, 0.5, 1]));

    // Beech mein cake (cream)
    const cream = [Color(0xFFFFFBF7), Color(0xFFF1DCD3)];
    final candle = RRect.fromRectAndRadius(const Rect.fromLTWH(250, 182, 12, 32), const Radius.circular(6));
    final top = RRect.fromRectAndRadius(const Rect.fromLTWH(221, 216, 70, 44), const Radius.circular(11));
    final bottom = RRect.fromRectAndRadius(const Rect.fromLTWH(204, 266, 104, 58), const Radius.circular(13));
    _shadow(canvas, bottom);
    _shadow(canvas, top);
    canvas.drawRRect(candle, _vgrad(candle.outerRect, cream));
    final flame = Path()
      ..moveTo(256, 148)
      ..cubicTo(267, 161, 269, 170, 263, 177)
      ..cubicTo(259, 182, 253, 182, 249, 177)
      ..cubicTo(243, 170, 245, 161, 256, 148)
      ..close();
    canvas.drawPath(flame, _vgrad(const Rect.fromLTWH(243, 148, 26, 34), const [Color(0xFFFFF4CF), Color(0xFFF0B24A)]));
    canvas.drawRRect(top, _vgrad(top.outerRect, cream));
    canvas.drawRRect(bottom, _vgrad(bottom.outerRect, cream));

    // Mulberry frosting
    final icing = Paint()
      ..isAntiAlias = true
      ..color = _frosting
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(223, 229)
        ..quadraticBezierTo(232, 239, 242, 229)
        ..quadraticBezierTo(251, 239, 261, 229)
        ..quadraticBezierTo(270, 239, 280, 229)
        ..quadraticBezierTo(286, 235, 289, 231),
      icing..strokeWidth = 6,
    );
    canvas.drawPath(
      Path()
        ..moveTo(206, 283)
        ..quadraticBezierTo(218, 295, 231, 283)
        ..quadraticBezierTo(243, 295, 256, 283)
        ..quadraticBezierTo(269, 295, 282, 283)
        ..quadraticBezierTo(294, 295, 306, 283),
      icing..strokeWidth = 7,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}
