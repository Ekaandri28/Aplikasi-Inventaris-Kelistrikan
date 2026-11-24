import 'package:flutter/material.dart';

class ScanResultStyle {
  ScanResultStyle._();

  // COLORS

  static const Color primary = Color(0xFF0D9488);
  static const Color primaryDark = Color(0xFF0D7D74);
  static const Color primaryLight = Color(0xFFF0FDF9);
  static const Color primaryBorder = Color(0xFFCCFBF1);

  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color green = Color(0xFF15803D);
  static const Color greenLight = Color(0xFFF0FDF4);
  static const Color greenBorder = Color(0xFFBBF7D0);

  static const Color blue = Color(0xFF0369A1);
  static const Color blueLight = Color(0xFFE0F2FE);

  static const Color orange = Color(0xFFEA580C);

  static const Color border = Color(0xFFF1F5F9);
  static const Color rowBackground = Color(0xFFF8FAFC);

  static const Color accordionIconBackground = Color(0xFFF0FDF9);
  static const Color statusIconBackground = Color(0xFFE6F7F5);

  static const Color verifiedColor = Color(0xFF047857);
  static const Color verifiedBackground = Color(0xFFECFDF5);
  static const Color verifiedBorder = Color(0xFFA7F3D0);

  static const Color secondaryButtonBorder = Color(0x804C7D74);

  // DIMENSIONS

  static const double cardRadius = 24;
  static const double imageSize = 100;

  // TEXT STYLES

  static const TextStyle headerTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18,
    fontWeight: FontWeight.w800,
    color: Colors.white,
  );

  static const TextStyle cartBadge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 9,
    fontWeight: FontWeight.w800,
    color: Colors.white,
  );

  static const TextStyle statusTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );

  static const TextStyle scanTimestamp = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: textMuted,
  );

  static const TextStyle verifiedText = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 9,
    fontWeight: FontWeight.w800,
    color: verifiedColor,
    letterSpacing: 0.3,
  );

  static const TextStyle itemName = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: textPrimary,
    height: 1.4,
  );

  static const TextStyle itemCode = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: blue,
  );

  static const TextStyle itemStatus = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: green,
  );

  static const TextStyle itemId = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static const TextStyle specificationLabel = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: textSecondary,
    letterSpacing: 0.55,
  );

  static const TextStyle specificationValue = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: primaryDark,
  );

  static const TextStyle locationTitle = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: primaryDark,
  );

  static const TextStyle locationDescription = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 11.5,
    fontWeight: FontWeight.w400,
    color: Color(0xFF475569),
    height: 1.65,
  );

  static const TextStyle actionPrimaryText = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: Colors.white,
  );

  static const TextStyle actionSecondaryText = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: primaryDark,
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
          blurRadius: 10,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration get statusCardDecoration {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: border),
    );
  }

  static BoxDecoration get verifiedBadgeDecoration {
    return BoxDecoration(
      color: verifiedBackground,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: verifiedBorder),
    );
  }

  static BoxDecoration get imageDecoration {
    return BoxDecoration(
      color: const Color(0xFFF1F5F9),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    );
  }

  static BoxDecoration get specificationDecoration {
    return BoxDecoration(
      color: rowBackground,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: border),
    );
  }

  static BoxDecoration get locationDecoration {
    return BoxDecoration(
      color: primaryLight,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: primaryBorder),
    );
  }

  static BoxDecoration get actionCardDecoration {
    return BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(cardRadius),
      border: Border.all(color: border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 10,
          offset: Offset(0, 2),
        ),
      ],
    );
  }
}
