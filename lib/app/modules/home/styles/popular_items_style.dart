import 'package:flutter/material.dart';

class PopularItemsStyle {
  static const Color textColor = Color(0xFF1F2937);
  static const Color titleColor = Color(0xFF111827);
  static const Color mutedColor = Color(0xFF6B7280);
  static const Color tealColor = Color(0xFF1CA393);
  static const Color darkTealColor = Color(0xFF1B5E54);
  static const Color orangeColor = Color(0xFFF97316);
  static const Color backgroundColor = Color(0xFFF3F4F6);
  static const Color borderColor = Color(0xFFF3F4F6);

  static const double cardRadius = 16;

  static const TextStyle sectionTitle = TextStyle(
    color: titleColor,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.38,
  );

  static const TextStyle sectionSubtitle = TextStyle(
    color: mutedColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );

  static const TextStyle cardTitle = TextStyle(
    color: textColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle itemName = TextStyle(
    color: textColor,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static const TextStyle itemCount = TextStyle(
    color: tealColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle itemPercentage = TextStyle(
    color: Color(0xFF0D9488),
    fontSize: 10,
    fontWeight: FontWeight.w700,
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(
      Radius.circular(cardRadius),
    ),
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