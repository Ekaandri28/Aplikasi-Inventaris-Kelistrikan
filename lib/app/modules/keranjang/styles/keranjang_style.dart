import 'package:flutter/material.dart';

class KeranjangStyle {
  KeranjangStyle._();

  // COLORS

  static const Color primary = Color(0xFF0B7A70);
  static const Color primaryDark = Color(0xFF046E63);
  static const Color primaryDeep = Color(0xFF0D6B63);

  static const Color background = Color(0xFFF5F7FB);
  static const Color white = Colors.white;

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color border = Color(0xFFE2E8F4);
  static const Color cardBorder = Color(0xFFEEF2F8);

  static const Color guideBackground = Color(0xFFF0F3FB);

  static const Color green = Color(0xFF00695C);
  static const Color greenLight = Color(0xFFB3FAEA);
  static const Color greenSoft = Color(0xFFD3F4EE);

  static const Color orange = Color(0xFFE99518);

  static const Color red = Color(0xFFE11D48);

  static const Color yellowBackground = Color(0xFFFEF5E7);
  static const Color yellowText = Color(0xFF9C6A1E);

  // HEADER

  static const TextStyle headerTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: white,
    letterSpacing: -0.5,
  );

  static const TextStyle headerBadge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: white,
  );

  // SECTION TITLE

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 13.5,
    fontWeight: FontWeight.w800,
    color: textPrimary,
  );

  static const TextStyle sectionDescription = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: textSecondary,
    height: 1.5,
  );

  // SELECT ALL

  static const TextStyle selectAllTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 13.5,
    fontWeight: FontWeight.w800,
    color: textPrimary,
  );

  static const TextStyle selectAllCaption = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static const TextStyle selectedBadge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w800,
    color: Color(0xFF055B52),
  );

  // ITEM

  static const TextStyle itemName = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: textPrimary,
    height: 1.4,
  );

  static const TextStyle itemLocation = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: textSecondary,
    height: 1.4,
  );

  static const TextStyle itemCode = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: Color(0xFF4F5D75),
  );

  static const TextStyle itemStatus = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 9,
    fontWeight: FontWeight.w800,
    color: green,
  );

  static const TextStyle notSelected = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: yellowText,
  );

  static const TextStyle savedCaption = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: textMuted,
  );

  // SPECIFICATION

  static const TextStyle specificationTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle specificationLabel = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10.5,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static const TextStyle specificationValue = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10.5,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    height: 1.4,
  );

  // FOOTER

  static const TextStyle footerLabel = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: textSecondary,
    height: 1.5,
    letterSpacing: 0.55,
  );

  static const TextStyle footerNumber = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: primary,
  );

  static const TextStyle footerUnit = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle footerCaption = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: Color(0xFF475569),
  );

  static const TextStyle submitButton = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: white,
  );

  // DECORATIONS

  static BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: cardBorder),
    boxShadow: const [
      BoxShadow(
        color: Color(0x08000000),
        blurRadius: 12,
        offset: Offset(0, 3),
      ),
    ],
  );

  static BoxDecoration sectionDecoration = BoxDecoration(
    color: guideBackground,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: border),
  );

  static BoxDecoration specificationDecoration = BoxDecoration(
    color: const Color(0xFFF8FAFD),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: border),
  );

  static BoxDecoration imageDecoration = BoxDecoration(
    color: const Color(0xFFF1F5F9),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: border),
  );
}