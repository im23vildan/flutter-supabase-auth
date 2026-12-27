import 'package:flutter/material.dart';

// Siyah-beyaz tema renkleri
const Color _siyah = Colors.black;
const Color _beyaz = Colors.white;

// Seçili tema (düğmeyle değiştirilir, başlangıçta cihaz ayarı)
final ValueNotifier<ThemeMode> temaModu = ValueNotifier(ThemeMode.system);

// Açık ve koyu tema aynı şablondan üretilir
ThemeData temaOlustur(Brightness parlaklik) {
  final bool koyu = parlaklik == Brightness.dark;
  final Color on = koyu ? _beyaz : _siyah; // yazı ve çizgi rengi
  final Color arka = koyu ? _siyah : _beyaz; // zemin rengi

  OutlineInputBorder kenar(double kalinlik, [Color? renk]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: renk ?? on, width: kalinlik),
    );
  }

  return ThemeData(
    brightness: parlaklik,
    scaffoldBackgroundColor: arka,
    colorScheme: ColorScheme(
      brightness: parlaklik,
      primary: on,
      onPrimary: arka,
      secondary: on,
      onSecondary: arka,
      error: on,
      onError: arka,
      surface: arka,
      onSurface: on,
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      hintStyle: TextStyle(color: on.withValues(alpha: 0.4)),
      enabledBorder: kenar(1, on.withValues(alpha: 0.35)),
      focusedBorder: kenar(2),
      errorBorder: kenar(1.5),
      focusedErrorBorder: kenar(2.5),
      errorMaxLines: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: on,
        foregroundColor: arka,
        elevation: 0,
        minimumSize: const Size.fromHeight(54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: on,
      contentTextStyle: TextStyle(color: arka),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
