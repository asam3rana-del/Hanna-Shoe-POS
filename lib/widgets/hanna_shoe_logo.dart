import 'package:flutter/material.dart';

/// Hanna Software Series — Shoes ka HD logo (app icon jaisa, series ka andaaz): royal blue background,
/// patli gold ring, gold "H" ke do sutoon, beech mein cream juta (gehra sole, neeli silai aur fete).
/// Asal design: app_icon/hanna_shoe_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaShoeLogo extends StatelessWidget {
  const HannaShoeLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Tan-gold chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFE8B06A).withValues(alpha: 0.35), blurRadius: size * 0.4),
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

  static const _stitch = Color(0xFF1D4FA3); // silai / fete (gehra neela)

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

    // Background: royal blue radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFF2F6FD0), Color(0xFF153E86), Color(0xFF071A3D)],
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

    // Beech mein juta (cream upper + gehra sole), saye ke saath
    final upper = shoeUpperPath();
    final sole = RRect.fromRectAndRadius(const Rect.fromLTWH(204, 288, 110, 16), const Radius.circular(8));
    final shadow = Paint()
      ..isAntiAlias = true
      ..color = Colors.black.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawPath(upper.shift(const Offset(0, 5)), shadow);
    _shadow(canvas, sole);
    canvas.drawPath(upper, _vgrad(upper.getBounds(), const [Color(0xFFFFFBF5), Color(0xFFEFDCC6)]));
    canvas.drawRRect(sole, Paint()
      ..isAntiAlias = true
      ..color = const Color(0xFF0B2350));

    // Neeli silai (nuqte) aur fete
    final stitch = Path()
      ..moveTo(214, 270)
      ..cubicTo(246, 268, 282, 266, 306, 278);
    final dot = Paint()
      ..isAntiAlias = true
      ..color = _stitch;
    for (final m in stitch.computeMetrics()) {
      for (double d = 0; d <= m.length; d += 10) {
        final t = m.getTangentForOffset(d);
        if (t != null) canvas.drawCircle(t.position, 2.2, dot);
      }
    }
    final lace = Paint()
      ..isAntiAlias = true
      ..color = _stitch
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(246, 236), const Offset(256, 229), lace);
    canvas.drawLine(const Offset(253, 243), const Offset(264, 235), lace);
    canvas.drawLine(const Offset(262, 248), const Offset(273, 240), lace);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}

/// Jute ka upper (512 x 512 icon ke naap mein) — logo aur [ShoeMark] dono yahi istemal karte hain.
Path shoeUpperPath() => Path()
  ..moveTo(208, 290)
  ..lineTo(208, 232)
  ..quadraticBezierTo(208, 218, 222, 218)
  ..lineTo(236, 218)
  ..cubicTo(242, 238, 258, 246, 274, 247)
  ..cubicTo(294, 249, 310, 261, 311, 281)
  ..lineTo(311, 290)
  ..close();

/// Chhota ek-rang juta (cards, watermark) — Material mein juta icon nahi, is liye logo wala nishaan.
class ShoeMark extends StatelessWidget {
  const ShoeMark({super.key, this.size = 24, this.color = const Color(0xFF1D4FA3)});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(size, size * 0.8), painter: _ShoeMarkPainter(color));
}

class _ShoeMarkPainter extends CustomPainter {
  const _ShoeMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Nishaan ka dabba: x 204..314, y 218..304 (110 x 86).
    final k = size.width / 110;
    canvas.save();
    canvas.translate(0, (size.height - 86 * k) / 2);
    canvas.scale(k);
    canvas.translate(-204, -218);
    final paint = Paint()
      ..isAntiAlias = true
      ..color = color;
    canvas.drawPath(shoeUpperPath(), paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(204, 292, 110, 12), const Radius.circular(6)), paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ShoeMarkPainter old) => old.color != color;
}
