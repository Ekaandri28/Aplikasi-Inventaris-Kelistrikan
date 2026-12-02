import 'package:flutter/material.dart';

class FormulirPeminjamanStyle {
  FormulirPeminjamanStyle._();

  // COLORS

  static const Color primary = Color(0xFF005C54);
  static const Color primaryLight = Color(0xFF89F5E7);
  static const Color background = Color(0xFFF5F7FB);
  static const Color white = Colors.white;

  static const Color textPrimary = Color(0xFF131B2E);
  static const Color textSecondary = Color(0xFF464555);
  static const Color textMuted = Color(0xFF64748B);

  static const Color border = Color(0xFFE2E8F0);
  static const Color cardBackground = Color(0xFFF2F3FF);

  static const Color greenSoft = Color(0x4C89F5E7);
  static const Color greenText = Color(0xFF005C54);

  static const Color orange = Color(0xFFFEA619);
  static const Color orangeBackground = Color(0x7FFFDDB8);
  static const Color orangeText = Color(0xFF855300);

  static const Color blueSoft = Color(0xFFEAEDFF);
  static const Color blueBadge = Color(0xFFE2E7FF);

  // PAKTA INTEGRITAS ACCORDION

  static const Color paktaBackground = Color(0xFFEFFAF8);
  static const Color paktaHeaderBackground = Color(0xFFE0F2F1);
  static const Color paktaBorder = Color(0xFFB2DFDB);
  static const Color paktaAccent = Color(0xFF0D9488);
  static const Color paktaText = Color(0xFF464555);

  static const Color red = Color(0xFFE11D48);

  // HEADER

  static const TextStyle headerTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.25,
    color: white,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: textPrimary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle label = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: textSecondary,
  );

  static const TextStyle value = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: textPrimary,
  );

  static const TextStyle smallValue = TextStyle(
    fontFamily: 'Inter',
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: 'Inter',
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: textSecondary,
  );

  static const TextStyle formId = TextStyle(
    fontFamily: 'Inter',
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: primary,
  );

  static const TextStyle statusText = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: orangeText,
  );

  static const TextStyle badgeText = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: primary,
  );

  static const TextStyle itemName = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: textPrimary,
  );

  static const TextStyle itemCode = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static const TextStyle itemLocation = TextStyle(
    fontFamily: 'Inter',
    fontSize: 9,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static const TextStyle inputText = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: textPrimary,
  );

  static const TextStyle buttonText = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.14,
    color: white,
  );

  // DIMENSIONS

  static const double horizontalPadding = 16;
  static const double cardRadius = 12;
  static const double fieldRadius = 8;

  // DECORATIONS

  static BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(cardRadius),
    boxShadow: const [
      BoxShadow(
        color: Color(0x140F172A),
        blurRadius: 16,
        offset: Offset(0, 4),
        spreadRadius: -4,
      ),
      BoxShadow(
        color: Color(0x0F0F172A),
        blurRadius: 8,
        offset: Offset(0, 2),
        spreadRadius: -2,
      ),
    ],
  );

  static BoxDecoration innerCardDecoration = BoxDecoration(
    color: cardBackground,
    borderRadius: BorderRadius.circular(cardRadius),
  );

  static BoxDecoration fieldDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(fieldRadius),
    border: Border.all(color: border),
  );

  static BoxDecoration signatureDecoration = BoxDecoration(
    color: cardBackground,
    borderRadius: BorderRadius.circular(cardRadius),
    border: Border.all(color: const Color(0xFFC7C4D7)),
  );
}
