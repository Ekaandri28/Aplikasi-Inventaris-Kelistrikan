import 'package:flutter/material.dart';

class RecentActivityStyle {
  RecentActivityStyle._();

  // =========================
  // COLORS
  // =========================

  static const Color titleColor = Color(0xFF111827);
  static const Color textColor = Color(0xFF1F2937);
  static const Color subtitleColor = Color(0xFF6B7280);
  static const Color mutedColor = Color(0xFF9CA3AF);

  static const Color primaryColor = Color(0xFF1C9889);

  static const Color cardColor = Colors.white;
  static const Color borderColor = Color(0x99ECFDF5);

  // Status dipinjam
  static const Color borrowedBackground = Color(0xFFFFF7ED);
  static const Color borrowedBorder = Color(0xFFFB923C);
  static const Color borrowedText = Color(0xFFF97316);

  // Status kembali
  static const Color returnedBackground = Color(0xFFECFDF5);
  static const Color returnedBorder = Color(0xFF10B981);
  static const Color returnedText = Color(0xFF059669);

  // Status terlambat
  static const Color lateBackground = Color(0xFFFFF1F2);
  static const Color lateBorder = Color(0xFFFDA4AF);
  static const Color lateText = Color(0xFFE11D48);

  // Avatar
  static const Color avatarOrange = Color(0xFFFFEDD5);
  static const Color avatarOrangeText = Color(0xFFB45309);

  static const Color avatarGreen = Color(0xFFDCFCE7);
  static const Color avatarGreenText = Color(0xFF047857);

  static const Color avatarRed = Color(0xFFFFE4E6);
  static const Color avatarRedText = Color(0xFFBE123C);

  // =========================
  // SPACING
  // =========================

  static const double sectionSpacing = 12;
  static const double cardSpacing = 10;
  static const double cardPadding = 14;
  static const double cardRadius = 16;
  static const double avatarSize = 40;

  // =========================
  // TEXT STYLES
  // =========================

  static const TextStyle title = TextStyle(
    color: titleColor,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.38,
  );

  static const TextStyle subtitle = TextStyle(
    color: subtitleColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );

  static const TextStyle borrowerName = TextStyle(
    color: textColor,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const TextStyle borrowerRole = TextStyle(
    color: subtitleColor,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle itemName = TextStyle(
    color: Colors.black,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static const TextStyle time = TextStyle(
    color: mutedColor,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle viewAll = TextStyle(
    color: primaryColor,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static const TextStyle avatarText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle statusText = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  // =========================
  // DECORATION
  // =========================

  static BoxDecoration cardDecoration = BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.circular(cardRadius),
    border: Border.all(
      color: borderColor,
      width: 1,
    ),
    boxShadow: const [
      BoxShadow(
        color: Color(0x0C000000),
        blurRadius: 2,
        offset: Offset(0, 1),
      ),
    ],
  );
}