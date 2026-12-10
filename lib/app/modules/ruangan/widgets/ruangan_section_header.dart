import 'package:flutter/material.dart';

import '../styles/ruangan_style.dart';

class RuanganSectionHeader extends StatelessWidget {
  final int totalUnits;

  const RuanganSectionHeader({super.key, required this.totalUnits});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
      child: Row(
        children: [
          const SizedBox(
            width: 6,
            height: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: RuanganStyle.primary,
                borderRadius: BorderRadius.all(Radius.circular(9999)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'DAFTAR RUANGAN LABORATORIUM',
              style: RuanganStyle.sectionTitle,
            ),
          ),
          const SizedBox(width: 8),
          DecoratedBox(
            decoration: const BoxDecoration(
              color: Color(0xFFF0FDFA),
              borderRadius: BorderRadius.all(Radius.circular(8)),
              border: Border.fromBorderSide(
                BorderSide(width: 1, color: Color(0xFFCCFBF1)),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              child: Text(
                'Total: $totalUnits Alat',
                style: RuanganStyle.totalBadge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
