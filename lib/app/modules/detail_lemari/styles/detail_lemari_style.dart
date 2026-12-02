import 'package:flutter/material.dart';

class DetailLemariStyle {
  DetailLemariStyle._();

  // WARNA UTAMA
  static const Color primary = Color(0xFF0D9488);
  static const Color blue = Color(0xFF1D4ED8);

  // WARNA DASAR
  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;
  static const Color title = Color(0xFF1E293B);
  static const Color subtitle = Color(0xFF94A3B8);
  static const Color border = Color(0xFFF1F5F9);

  // STATUS READY
  static const Color green = Color(0xFF10B981);
  static const Color greenDark = Color(0xFF047857);
  static const Color greenBackground = Color(0xFFECFDF5);
  static const Color greenBorder = Color(0xFFA7F3D0);

  // STATUS DIPINJAM
  static const Color yellow = Color(0xFFF59E0B);
  static const Color yellowDark = Color(0xFFB45309);
  static const Color yellowBackground = Color(0xFFFFFBEB);
  static const Color yellowBorder = Color(0xFFFDE68A);

  // STATUS RUSAK
  static const Color red = Color(0xFFF43F5E);
  static const Color redDark = Color(0xFFBE123C);
  static const Color redBackground = Color(0xFFFFF1F2);
  static const Color redBorder = Color(0xFFFECDD3);

  // TEXT STYLE
  static const TextStyle heading = TextStyle(
    color: title,
    fontSize: 17,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle subtitleText = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle sectionTitle = TextStyle(
    color: title,
    fontSize: 14,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle tableHeader = TextStyle(
    color: subtitle,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle itemName = TextStyle(
    color: title,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 1.4,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle itemDescription = TextStyle(
    color: subtitle,
    fontSize: 10,
    height: 1.5,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle itemLocation = TextStyle(
    color: Color(0xFF64748B),
    fontSize: 10,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle availabilityNumber = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle availabilityLabel = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w600,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle quantityText = TextStyle(
    color: primary,
    fontSize: 12,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle summaryTitle = TextStyle(
    color: title,
    fontSize: 12,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle summarySubtitle = TextStyle(
    color: subtitle,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
  );

  static const TextStyle summaryTotal = TextStyle(
    color: white,
    fontSize: 12,
    fontWeight: FontWeight.w800,
    fontFamily: 'Plus Jakarta Sans',
  );

  // DEKORASI KARTU
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: const Color(0xFFE2E8F0)),
    boxShadow: const [
      BoxShadow(color: Color(0x08000000), blurRadius: 5, offset: Offset(0, 2)),
    ],
  );

  static BoxDecoration get itemIconDecoration => BoxDecoration(
    color: const Color(0xFFF0FDFA),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: const Color(0xFFCCFBF1)),
  );

  static BoxDecoration get tableHeaderDecoration => const BoxDecoration(
    color: Color(0xFFF8FAFC),
    border: Border(bottom: BorderSide(color: border)),
  );

  static BoxDecoration get totalUnitDecoration => BoxDecoration(
    color: const Color(0xFFF0FDFA),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: const Color(0xFFCCFBF1)),
  );

  static BoxDecoration get summaryDecoration => BoxDecoration(
    color: const Color(0xFFF8FAFC),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: border),
  );

  static BoxDecoration get totalBadgeDecoration => BoxDecoration(
    color: primary,
    borderRadius: BorderRadius.circular(8),
    boxShadow: const [
      BoxShadow(color: Color(0x08000000), blurRadius: 2, offset: Offset(0, 1)),
    ],
  );
}
