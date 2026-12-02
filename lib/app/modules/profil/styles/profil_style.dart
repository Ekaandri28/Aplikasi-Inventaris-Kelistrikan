import 'package:flutter/material.dart';

class ProfilStyle {
  ProfilStyle._();

  static const Color primary = Color(0xFF0D9488);
  static const Color primaryDark = Color(0xFF115E59);
  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;

  static const Color title = Color(0xFF1E293B);
  static const Color subtitle = Color(0xFF64748B);
  static const Color muted = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);

  static const Color red = Color(0xFFE11D48);
  static const Color redBackground = Color(0xFFFFF1F2);

  static const double cardRadius = 18;

  static const TextStyle appBarTitle = TextStyle(
    color: white,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle name = TextStyle(
    color: white,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle subtitleWhite = TextStyle(
    color: Color(0xFFCCFBF1),
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle sectionTitle = TextStyle(
    color: title,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle label = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle value = TextStyle(
    color: title,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle menuTitle = TextStyle(
    color: title,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle menuSubtitle = TextStyle(
    color: subtitle,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(cardRadius)),
    border: Border.fromBorderSide(BorderSide(color: border)),
    boxShadow: [
      BoxShadow(color: Color(0x08000000), blurRadius: 8, offset: Offset(0, 3)),
    ],
  );
}
