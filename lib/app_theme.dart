import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

const midnight = Color(0xFF0B1530);
const cobalt = Color(0xFF354FEB);
const ink = Color(0xFF15203B);
const slate = Color(0xFF58667E);
const hairline = Color(0xFFD7DEEB);
const frost = Color(0xFFF5F7FC);

ThemeData buildAppTheme() {
  final regular = GoogleFonts.kanit();
  final medium = GoogleFonts.kanit(fontWeight: FontWeight.w500);
  final semiBold = GoogleFonts.kanit(fontWeight: FontWeight.w600);
  const corners = BorderRadius.all(Radius.circular(15));
  const inputBorder = OutlineInputBorder(
    borderRadius: corners,
    borderSide: BorderSide(color: hairline),
  );
  const buttonShape = RoundedRectangleBorder(borderRadius: corners);
  return ThemeData(
    fontFamily: regular.fontFamily,
    textTheme: TextTheme(
      headlineSmall: semiBold.copyWith(fontSize: 25, height: 1.35, color: ink),
      labelMedium: medium.copyWith(
        fontSize: 16,
        height: 1.4,
        color: ink,
        letterSpacing: 0,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(seedColor: cobalt).copyWith(
      primary: cobalt,
      onPrimary: Colors.white,
      onSurface: ink,
      surface: frost,
      error: const Color(0xFFA32D41),
    ),
    scaffoldBackgroundColor: frost,
    appBarTheme: AppBarThemeData(
      backgroundColor: midnight,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: medium.copyWith(
        color: const Color(0xFFB6C8FF),
        fontSize: 13,
        letterSpacing: 2.5,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: Colors.white,
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: const BorderSide(color: cobalt, width: 1.8),
      ),
      hintStyle: regular.copyWith(color: const Color(0xFF67738B), fontSize: 15),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: cobalt,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(54),
        textStyle: medium.copyWith(fontSize: 18, letterSpacing: 0),
        elevation: 2,
        shadowColor: const Color(0x77354FEB),
        shape: buttonShape,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: slate,
        backgroundColor: Colors.white,
        side: const BorderSide(color: hairline),
        minimumSize: const Size.fromHeight(50),
        textStyle: medium.copyWith(fontSize: 16, letterSpacing: 0),
        shape: buttonShape,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFFA32D41),
      contentTextStyle: regular.copyWith(color: Colors.white, fontSize: 15),
      shape: buttonShape,
    ),
  );
}
