import 'package:flutter/material.dart';

class ScanStyle {
  ScanStyle._();

  // COLORS
  static const Color primary = Color(0xFF0D9488);
  static const Color primaryDark = Color(0xFF0F766E);
  static const Color primaryLight = Color(0xFFF0FDFA);
  static const Color primaryBorder = Color(0xFFCCFBF1);
  static const Color primaryAccent = Color(0xFF99F6E4);

  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color border = Color(0xFFE2E8F0);

  static const Color blue = Color(0xFF2563EB);
  static const Color blueLight = Color(0xFFEFF6FF);

  static const Color orange = Color(0xFFF59E0B);
  static const Color orangeLight = Color(0xFFFFFBEB);

  // RADIUS
  static const double cardRadius = 20;
  static const double smallRadius = 14;

  // TEXT STYLES
  static const TextStyle headerTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    letterSpacing: -0.4,
  );

  static const TextStyle headerSubtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.5,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle sectionSubtitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.5,
  );

  static const TextStyle actionTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle actionSubtitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: white,
  );

  static const TextStyle informationTitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: blue,
  );

  static const TextStyle informationSubtitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.6,
  );

  // DECORATIONS
  static BoxDecoration get cardDecoration {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(cardRadius),
      border: Border.all(color: border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration get iconDecoration {
    return BoxDecoration(
      color: primaryLight,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: primaryBorder),
    );
  }

  static BoxDecoration get scanCardDecoration {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primaryDark],
      ),
      borderRadius: BorderRadius.circular(24),
      boxShadow: const [
        BoxShadow(
          color: Color(0x260D9488),
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    );
  }
}
