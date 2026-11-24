import 'package:flutter/material.dart';

class PeminjamStyle {
  PeminjamStyle._();

  // Warna utama mengikuti navbar
  static const Color primary = Color(0xFF0D9488);
  static const Color primaryDark = Color(0xFF0D9488);

  // Warna pendukung mengikuti navbar
  static const Color primaryLight = Color(0xFFF0FDFA);
  static const Color primaryBorder = Color(0xFFCCFBF1);
  static const Color primaryAccent = Color(0xFF99F6E4);

  // Background
  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Color(0xFFFFFFFF);

  // Teks
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // Border
  static const Color border = Color(0xFFE2E8F0);

  // Status amber
  static const Color amber = Color(0xFFF59E0B);
  static const Color amberBackground = Color(0xFFFFFBEB);
  static const Color amberText = Color(0xFFB45309);

  // Status merah
  static const Color red = Color(0xFFDC2626);
  static const Color redBackground = Color(0xFFFFF1F2);

  // Status hijau
  static const Color green = Color(0xFF059669);
  static const Color greenBackground = Color(0xFFECFDF5);

  // Warna informasi
  static const Color blue = Color(0xFF2563EB);
  static const Color blueBackground = Color(0xFFE0F2FE);

  static const double cardRadius = 16;
  static const double smallRadius = 12;

  // Header
  static const TextStyle headerTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: -0.40,
    color: white,
  );

  // Judul bagian
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  // Nama peminjam
  static const TextStyle borrowerName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle borrowerIdentity = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static const TextStyle borrowerJob = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: primary,
  );

  static const TextStyle smallLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );

  // Dekorasi kartu
  static BoxDecoration cardDecoration({
    Color borderColor = border,
  }) {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(cardRadius),
      border: Border.all(color: borderColor),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  // Dekorasi pencarian
  static BoxDecoration searchDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(smallRadius),
    border: Border.all(
      color: primaryBorder,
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
