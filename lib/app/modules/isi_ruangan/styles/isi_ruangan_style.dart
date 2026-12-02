import 'package:flutter/material.dart';

class IsiRuanganStyle {
  IsiRuanganStyle._();

  static const Color primary = Color(0xFF0D9488);
  static const Color blue = Color(0xFF2563EB);
  static const Color blueDark = Color(0xFF1D4ED8);

  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;

  static const Color title = Color(0xFF1E293B);
  static const Color subtitle = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);

  static const Color green = Color(0xFF059669);
  static const Color greenBackground = Color(0xFFECFDF5);

  static const Color yellow = Color(0xFFD97706);
  static const Color yellowBackground = Color(0xFFFFFBEB);

  static const Color red = Color(0xFFE11D48);
  static const Color redBackground = Color(0xFFFFF1F2);

  static const TextStyle heading = TextStyle(
    color: title,
    fontSize: 17,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
    height: 1.35,
  );

  static const TextStyle sectionTitle = TextStyle(
    color: title,
    fontSize: 13,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle normal = TextStyle(
    color: subtitle,
    fontSize: 10,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle cardTitle = TextStyle(
    color: title,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle smallLabel = TextStyle(
    color: subtitle,
    fontSize: 9,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(13)),
    border: Border.fromBorderSide(BorderSide(color: border, width: 1)),
    boxShadow: [
      BoxShadow(color: Color(0x08000000), blurRadius: 5, offset: Offset(0, 2)),
    ],
  );

  static const BoxDecoration searchDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.all(Radius.circular(12)),
    border: Border.fromBorderSide(BorderSide(color: border)),
    boxShadow: [
      BoxShadow(color: Color(0x0C000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );

  static const BoxDecoration picDecoration = BoxDecoration(
    color: Color(0xFFF8FAFC),
    borderRadius: BorderRadius.all(Radius.circular(12)),
    border: Border.fromBorderSide(BorderSide(color: border)),
  );

  static const BoxDecoration blueBadgeDecoration = BoxDecoration(
    color: Color(0xFFEFF6FF),
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  static const BoxDecoration readyDecoration = BoxDecoration(
    color: greenBackground,
    borderRadius: BorderRadius.all(Radius.circular(9)),
    border: Border.fromBorderSide(BorderSide(color: Color(0xFFA7F3D0))),
  );
}
