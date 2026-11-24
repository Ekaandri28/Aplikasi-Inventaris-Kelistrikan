import 'package:flutter/material.dart';

class RuanganStyle {
  RuanganStyle._();

  // =========================
  // COLORS - NAVBAR THEME
  // =========================

  static const Color primary = Color(0xFF0D9488);
  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;

  static const Color title = Color(0xFF1E293B);
  static const Color subtitle = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // Aksen mengikuti navbar
  static const Color tealLight = Color(0xFFF0FDFA);
  static const Color tealBorder = Color(0xFFCCFBF1);
  static const Color tealAccent = Color(0xFF99F6E4);

  // Status hijau
  static const Color greenBackground = Color(0xFFECFDF5);
  static const Color greenBorder = Color(0xFFA7F3D0);
  static const Color greenText = Color(0xFF047857);

  // Status kuning
  static const Color yellowBackground = Color(0xFFFFFBEB);
  static const Color yellowBorder = Color(0xFFFDE68A);
  static const Color yellowText = Color(0xFFB45309);

  // Status merah
  static const Color redBackground = Color(0xFFFFF1F2);
  static const Color redBorder = Color(0xFFFECDD3);
  static const Color redText = Color(0xFFE11D48);

  static const Color progressBackground = Color(0xFFF1F5F9);

  // =========================
  // HEADER
  // =========================

  static const double headerHeight = 60;
  static const double headerRadius = 32;

  static const BoxDecoration headerDecoration = BoxDecoration(
    color: primary,
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(headerRadius),
      bottomRight: Radius.circular(headerRadius),
    ),
  );

  static const TextStyle headerTitle = TextStyle(
    color: white,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: -0.40,
    fontFamily: 'Plus Jakarta Sans',
  );

  // =========================
  // SEARCH & FILTER
  // =========================

  static const EdgeInsets searchPadding = EdgeInsets.fromLTRB(
    16,
    12,
    16,
    0,
  );

  static const double searchHeight = 44;
  static const double searchRadius = 16;

  static const TextStyle searchHint = TextStyle(
    color: textMuted,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle searchInput = TextStyle(
    color: textPrimary,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle filterText = TextStyle(
    color: primary,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const BoxDecoration searchDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(
      Radius.circular(searchRadius),
    ),
    border: Border.fromBorderSide(
      BorderSide(
        width: 1,
        color: border,
      ),
    ),
    boxShadow: [
      BoxShadow(
        color: Color(0x0C000000),
        blurRadius: 2,
        offset: Offset(0, 1),
      ),
    ],
  );

  static const BoxDecoration searchBorderDecoration = BoxDecoration(
    border: Border.fromBorderSide(
      BorderSide(
        width: 1,
        color: border,
      ),
    ),
    borderRadius: BorderRadius.all(
      Radius.circular(searchRadius),
    ),
  );

  static const BoxDecoration filterDecoration = BoxDecoration(
    color: tealLight,
    borderRadius: BorderRadius.all(
      Radius.circular(8),
    ),
  );

  // =========================
  // SECTION HEADER
  // =========================

  static const TextStyle sectionTitle = TextStyle(
    color: Color(0xFF334155),
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle totalBadge = TextStyle(
    color: primary,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    fontFamily: 'Plus Jakarta Sans',
  );

  // =========================
  // ROOM CARD
  // =========================

  static const double cardRadius = 16;
  static const double cardPadding = 14;

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(
      Radius.circular(cardRadius),
    ),
    border: Border.fromBorderSide(
      BorderSide(
        width: 1,
        color: Color(0x0C134E4A),
      ),
    ),
    boxShadow: [
      BoxShadow(
        color: Color(0x0C000000),
        blurRadius: 2,
        offset: Offset(0, 1),
      ),
    ],
  );

  static const TextStyle roomName = TextStyle(
    color: title,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.38,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle roomDescription = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle statusText = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle availabilityLabel = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle availabilityValue = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle personInCharge = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const BoxDecoration progressDecoration = BoxDecoration(
    color: progressBackground,
    borderRadius: BorderRadius.all(
      Radius.circular(9999),
    ),
  );

  static const BoxDecoration dividerDecoration = BoxDecoration(
    border: Border(
      top: BorderSide(
        width: 1,
        color: Color(0xFFF1F5F9),
      ),
    ),
  );
}