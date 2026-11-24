import 'package:flutter/material.dart';

class ActiveBorrowersStyle {
  static const Color titleColor = Color(0xFF111827);
  static const Color textColor = Color(0xFF1F2937);
  static const Color subtitleColor = Color(0xFF6B7280);
  static const Color mutedColor = Color(0xFF9CA3AF);

  static const Color darkTeal = Color(0xFF1B5E54);
  static const Color teal = Color(0xFF199885);
  static const Color mintBackground = Color(0xFFE6F8F2);

  static const Color firstAvatar = Color(0xFF1B5E54);
  static const Color secondAvatar = Color(0xFFCCFBF1);
  static const Color thirdAvatar = Color(0xFFDCFCE7);

  static const Color secondAvatarText = Color(0xFF115E59);
  static const Color thirdAvatarText = Color(0xFF065F46);

  static const Color borderColor = Color(0x99ECFDF5);
  static const Color rankBackground = Color(0xFFF3F4F6);

  static const double cardRadius = 16;

  static const TextStyle sectionTitle = TextStyle(
    color: titleColor,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.38,
  );

  static const TextStyle sectionSubtitle = TextStyle(
    color: subtitleColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );

  static const TextStyle periodText = TextStyle(
    color: teal,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const TextStyle borrowerName = TextStyle(
    color: textColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle borrowerRole = TextStyle(
    color: mutedColor,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle avatarText = TextStyle(
    color: Colors.white,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle rankText = TextStyle(
    color: Color(0xFF4B5563),
    fontSize: 9,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static const TextStyle firstRankText = TextStyle(
    color: Color(0xFF047857),
    fontSize: 9,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static const TextStyle borrowingCount = TextStyle(
    color: textColor,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static const TextStyle borrowingLabel = TextStyle(
    color: subtitleColor,
    fontSize: 9,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle punctualityText = TextStyle(
    color: teal,
    fontSize: 9,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(
      Radius.circular(cardRadius),
    ),
    border: Border.fromBorderSide(
      BorderSide(
        width: 1,
        color: borderColor,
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
