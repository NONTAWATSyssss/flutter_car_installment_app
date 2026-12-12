import 'package:material_ui/material_ui.dart';

class CarLogo extends StatelessWidget {
  const CarLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.directions_car_rounded,
        size: size,
        color: const Color(0xFF60B7FF),
      ),
    );
  }
}
