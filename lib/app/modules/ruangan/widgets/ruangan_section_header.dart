import 'package:flutter/material.dart';

import '../styles/ruangan_style.dart';

class RuanganSectionHeader extends StatelessWidget {
  const RuanganSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 22, 16, 12),
      child: Row(
        children: [
          SizedBox(
            width: 6,
            height: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: RuanganStyle.primary,
                borderRadius: BorderRadius.all(
                  Radius.circular(9999),
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'DAFTAR RUANGAN LABORATORIUM',
              style: RuanganStyle.sectionTitle,
            ),
          ),
          SizedBox(width: 8),
          DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFF0FDFA),
              borderRadius: BorderRadius.all(
                Radius.circular(8),
              ),
              border: Border.fromBorderSide(
                BorderSide(
                  width: 1,
                  color: Color(0xFFCCFBF1),
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              child: Text(
                'Total: 48 Alat',
                style: RuanganStyle.totalBadge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}