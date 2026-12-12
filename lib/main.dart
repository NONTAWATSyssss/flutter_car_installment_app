import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import 'views/splash_screen_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'คำนวณค่างวดรถ',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const SplashScreenUi(),
    );
  }
}
