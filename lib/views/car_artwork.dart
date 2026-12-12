import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import 'car_logo.dart';

/// A dial around the original logo, scaled together on both screens.
class CarDial extends StatelessWidget {
  const CarDial({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: const _DialPainter(),
        child: Center(child: CarLogo(size: size * .53)),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  const _DialPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final paint = Paint();
    final face = Rect.fromCircle(center: center, radius: radius * .74);
    canvas.drawShadow(Path()..addOval(face), const Color(0x5414275E), 4, false);
    paint.shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Colors.white, Color(0xFFE7EEFF)],
    ).createShader(face);
    canvas.drawOval(face, paint);
    paint
      ..shader = null
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white;
    canvas.drawOval(face, paint);

    const start = math.pi * .84;
    const sweep = math.pi * 1.32;
    paint.strokeCap = StrokeCap.round;
    for (var i = 0; i <= 40; i++) {
      final angle = start + sweep * i / 40;
      final major = i % 5 == 0;
      paint
        ..color = major ? const Color(0xFFD7E4FF) : const Color(0x887D9ADD)
        ..strokeWidth = major ? 1.7 : 1;
      canvas.drawLine(
        center + Offset.fromDirection(angle, radius * (major ? .80 : .85)),
        center + Offset.fromDirection(angle, radius * .89),
        paint,
      );
    }
    final rim = Rect.fromCircle(center: center, radius: radius * .97);
    paint
      ..shader = const LinearGradient(
        colors: [Color(0xFFA785FF), Color(0xFF6076FF), Color(0xFF4BD4FF)],
      ).createShader(rim)
      ..strokeWidth = radius * .042;
    canvas.drawArc(rim, start, sweep, false, paint);
  }

  @override
  bool shouldRepaint(_DialPainter oldDelegate) => false;
}

/// Fine curves echo road markings at the edges of the navy panels.
class RoadBackdrop extends StatelessWidget {
  const RoadBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          radius: .5,
          colors: [Color(0xFF223573), midnight],
        ),
      ),
      child: CustomPaint(painter: const _RoadPainter(), child: child),
    );
  }
}

class _RoadPainter extends CustomPainter {
  const _RoadPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..shader = const LinearGradient(
        colors: [
          Color(0x9C936EFF),
          Color(0x005559EB),
          Color(0x005559EB),
          Color(0x9C47BCFF)
        ],
        stops: [0, .39, .61, 1],
      ).createShader(Offset.zero & size);
    for (var i = 0; i < 9; i++) {
      final y = h * (.21 + i * .057);
      final line = Path()
        ..moveTo(0, y)
        ..cubicTo(w * .16, y, w * .18, h * .83, w * .5, h * .82)
        ..cubicTo(w * .82, h * .82, w * .84, y, w, y);
      paint.strokeWidth = i == 4 ? 1.6 : .6;
      canvas.drawPath(line, paint);
    }
  }

  @override
  bool shouldRepaint(_RoadPainter oldDelegate) => false;
}
