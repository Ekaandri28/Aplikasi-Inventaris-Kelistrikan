import 'package:flutter/material.dart';

class LoginStyle {
  LoginStyle._();

  // Warna utama
  static const Color primary = Color(0xFF287A74);
  static const Color primaryDark = Color(0xFF1D625D);
  static const Color primaryDeep = Color(0xFF174D49);
  static const Color primaryLight = Color(0xFFDCEDEA);

  // Warna pendukung
  static const Color background = Color(0xFFF0F6F5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF193B38);
  static const Color textSecondary = Color(0xFF718986);

  // Ukuran logo
  static const double logoKemendikdasmenWidth = 170;
  static const double logoListrikWidth = 115;
  static const double logoListrikHeight = 115;

  // Ukuran komponen
  static const double logoContainerSize = 155;
  static const double buttonHeight = 58;

  // Sudut komponen
  static const BorderRadius cardRadius = BorderRadius.all(
    Radius.circular(28),
  );

  static const BorderRadius buttonRadius = BorderRadius.all(
    Radius.circular(30),
  );

  // Gradasi
  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF287A74),
      Color(0xFF1D625D),
    ],
  );
}