import 'package:flutter/material.dart';

class BarangStyle {
  BarangStyle._();

  // =========================
  // WARNA UTAMA
  // =========================

  static const Color primary = Color(0xFF2A9D8F);
  static const Color background = Color(0xFFF4F8F7);
  static const Color white = Colors.white;

  // =========================
  // HEADER
  // =========================

  static const double headerRadius = 32;

  static const EdgeInsets headerPadding = EdgeInsets.only(
    top: 15,
    left: 24,
    right: 24,
    bottom: 16,
  );

  static const TextStyle headerTitle = TextStyle(
    color: white,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.50,
    letterSpacing: 0.38,
  );

  static const BoxDecoration headerDecoration = BoxDecoration(
    color: primary,
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(headerRadius),
      bottomRight: Radius.circular(headerRadius),
    ),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );

  // =========================
  // INVENTORY SUMMARY
  // =========================

  static const Color summaryTitle = Color(0xFF1E293B);
  static const Color summarySubtitle = Color(0xFF64748B);

  static const Color readyColor = Color(0xFF10B981);
  static const Color borrowedColor = Color(0xFFF59E0B);
  static const Color serviceColor = Color(0xFFEF4444);

  static const Color readyText = Color(0xFF059669);
  static const Color borrowedText = Color(0xFFD97706);
  static const Color serviceText = Color(0xFFE11D48);

  static const Color summaryBackground = Color(0xFFF8FAFC);
  static const Color progressBackground = Color(0xFFF1F5F9);
  static const Color totalBadgeBackground = Color(0xFFEEF2FF);

  static const double summaryRadius = 16;
  static const double summaryPadding = 16;
  static const double summaryCardRadius = 12;

  static const TextStyle summaryHeading = TextStyle(
    color: summaryTitle,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const TextStyle totalBadge = TextStyle(
    color: Color(0xFF1F1F1F),
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.5,
    letterSpacing: 0.55,
  );

  static const TextStyle categoryLabel = TextStyle(
    color: summarySubtitle,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const TextStyle categoryValue = TextStyle(
    color: summaryTitle,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1,
    letterSpacing: -0.5,
  );

  static const TextStyle categoryUnit = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  // =========================
  // SEARCH & FILTERS
  // =========================

  static const Color searchTextColor = Color(0xFF1E293B);
  static const Color searchHintColor = Color(0xFF94A3B8);
  static const Color searchBorderColor = Color(0xCCE2E8F0);
  static const Color filterBackground = Color(0xFFF0FDFA);
  static const Color filterBorderColor = Color(0xFFCCFBF1);
  static const Color roomLabelColor = Color(0xFF64748B);
  static const Color roomValueColor = Color(0xFF1E293B);

  static const double searchFilterRadius = 12;
  static const double searchFilterSpacing = 10;

  static const EdgeInsets searchSectionPadding = EdgeInsets.fromLTRB(
    16,
    12,
    16,
    0,
  );

  static const EdgeInsets searchFieldPadding = EdgeInsets.fromLTRB(12, 0, 8, 0);

  static const EdgeInsets filterButtonPadding = EdgeInsets.all(6);

  static const EdgeInsets roomFilterPadding = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 10,
  );

  static const TextStyle searchHint = TextStyle(
    color: searchHintColor,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle roomLabel = TextStyle(
    color: roomLabelColor,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );

  static const TextStyle roomValue = TextStyle(
    color: roomValueColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const BoxDecoration searchFieldDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(searchFilterRadius)),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );

  static const BoxDecoration searchBorderDecoration = BoxDecoration(
    border: Border.fromBorderSide(
      BorderSide(width: 1, color: searchBorderColor),
    ),
    borderRadius: BorderRadius.all(Radius.circular(searchFilterRadius)),
  );

  static const BoxDecoration filterButtonDecoration = BoxDecoration(
    color: filterBackground,
    borderRadius: BorderRadius.all(Radius.circular(8)),
    border: Border.fromBorderSide(
      BorderSide(width: 1, color: filterBorderColor),
    ),
  );

  static const BoxDecoration roomFilterDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(searchFilterRadius)),
    border: Border.fromBorderSide(
      BorderSide(width: 1, color: searchBorderColor),
    ),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );
  // =========================
  // ITEM CARD
  // =========================

  static const Color itemCodeColor = Color(0xFF2563EB);
  static const Color itemNameColor = Color(0xFF0F172A);

  static const Color itemReadyBackground = Color(0xFFA7F3D0);
  static const Color itemReadyDot = Color(0xFF059669);
  static const Color itemReadyText = Color(0xFF047857);

  static const Color itemLocationBackground = Color(0xFFF8FAFC);
  static const Color itemBorderColor = Color(0xFFF1F5F9);
  static const Color itemLocationTitleColor = Color(0xFF2A9D8F);
  static const Color itemLocationLabelColor = Color(0xFF94A3B8);
  static const Color itemLocationValueColor = Color(0xFF1E293B);

  static const double itemCardRadius = 16;
  static const double itemCardPadding = 14;
  static const double itemImageSize = 56;
  static const double itemInfoSpacing = 12;
  static const double itemLocationRadius = 12;

  static const TextStyle itemCodeStyle = TextStyle(
    color: itemCodeColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle itemNameStyle = TextStyle(
    color: itemNameColor,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static const TextStyle itemReadyStyle = TextStyle(
    color: itemReadyText,
    fontSize: 10,
    fontWeight: FontWeight.w900,
    height: 1.50,
    letterSpacing: 0.50,
  );

  static const TextStyle itemLocationHeadingStyle = TextStyle(
    color: itemLocationTitleColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle itemLocationLabelStyle = TextStyle(
    color: itemLocationLabelColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static const TextStyle itemLocationValueStyle = TextStyle(
    color: itemLocationValueColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.38,
  );

  // SPESIFIKASI TEKNIS
  static const TextStyle specificationHeadingStyle = TextStyle(
    color: Color(0xFF1E293B),
    fontSize: 13,
    fontWeight: FontWeight.w800,
    height: 1.4,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle specificationLabelStyle = TextStyle(
    color: Color(0xFF64748B),
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle specificationValueStyle = TextStyle(
    color: Color(0xFF1E293B),
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle itemActionStyle = TextStyle(
    color: white,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const BoxDecoration itemCardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(itemCardRadius)),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );

  static const BoxDecoration itemReadyDecoration = BoxDecoration(
    color: itemReadyBackground,
    borderRadius: BorderRadius.all(Radius.circular(9999)),
  );

  static const BoxDecoration itemLocationDecoration = BoxDecoration(
    color: itemLocationBackground,
    borderRadius: BorderRadius.all(Radius.circular(itemLocationRadius)),
    border: Border.fromBorderSide(BorderSide(width: 1, color: itemBorderColor)),
  );

  static const BoxDecoration itemActionDecoration = BoxDecoration(
    color: primary,
    borderRadius: BorderRadius.all(Radius.circular(12)),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );
}
