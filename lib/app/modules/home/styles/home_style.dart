import 'package:flutter/material.dart';

class HomeStyle {
  HomeStyle._();

  // =========================
  // COLORS
  // =========================

  static const Color primary = Color(0xFF107569);
  static const Color primaryDark = Color(0xFF1B5E54);
  static const Color primaryLight = Color(0xFF1DA092);

  static const Color mint = Color(0xFF99F6E4);
  static const Color mintLight = Color(0xFFCCFBF1);

  static const Color orange = Color(0xFFF97316);

  static const Color background = Color(0xFFF4F8F7);
  static const Color white = Colors.white;

  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);

  static const Color green = Color(0xFF10B981);
  static const Color red = Color(0xFFEF4444);

  // =========================
  // HEADER
  // =========================

  static const double headerRadius = 28;

  static const EdgeInsets headerPadding = EdgeInsets.fromLTRB(
    20,
    18,
    20,
    24,
  );

  // =========================
  // CARD
  // =========================

  static const double cardRadius = 16;

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(
      Radius.circular(cardRadius),
    ),
    border: Border.fromBorderSide(
      BorderSide(
        color: Color(0xFFECFDF5),
        width: 1,
      ),
    ),
    boxShadow: [
      BoxShadow(
        color: Color(0x08000000),
        blurRadius: 12,
        offset: Offset(0, 4),
      ),
    ],
  );

  // =========================
  // TEXT
  // =========================

  static const TextStyle institutionTitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    color: white,
    letterSpacing: 0.3,
  );

  static const TextStyle institutionSubtitle = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w600,
    color: mint,
    letterSpacing: 0.45,
  );

  static const TextStyle welcomeText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: mintLight,
  );

  static const TextStyle userName = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: white,
  );

  static const TextStyle applicationSubtitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: mint,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: textPrimary,
  );

  static const TextStyle sectionSubtitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.5,
  );

  // =========================
  // NAVIGATION
  // =========================

  static const double navigationHeight = 78;

  static const Color navigationInactive = Color(0xFF8BCAC2);

  static const TextStyle navigationLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );

  static const double scanButtonSize = 56;
}



// =========================
// POPULAR ITEMS
// =========================

extension HomePopularItemsStyle on HomeStyle {
  static const Color popularText = Color(0xFF1F2937);
  static const Color popularTitle = Color(0xFF111827);
  static const Color popularMuted = Color(0xFF6B7280);
  static const Color popularTeal = Color(0xFF1CA393);
  static const Color popularDarkTeal = Color(0xFF1B5E54);
  static const Color popularOrange = Color(0xFFF97316);
  static const Color popularBackground = Color(0xFFF3F4F6);
  static const Color popularBorder = Color(0xFFF3F4F6);

  static const TextStyle popularSectionTitle = TextStyle(
    color: popularTitle,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.38,
  );

  static const TextStyle popularSectionSubtitle = TextStyle(
    color: popularMuted,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );

  static const TextStyle popularCardTitle = TextStyle(
    color: popularText,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle popularItemName = TextStyle(
    color: popularText,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static const TextStyle popularItemCount = TextStyle(
    color: popularTeal,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle popularItemPercentage = TextStyle(
    color: Color(0xFF0D9488),
    fontSize: 10,
    fontWeight: FontWeight.w700,
  );

  static const BoxDecoration popularCardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(Radius.circular(16)),
    border: Border.fromBorderSide(
      BorderSide(
        width: 1,
        color: Color(0x99ECFDF5),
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
}
