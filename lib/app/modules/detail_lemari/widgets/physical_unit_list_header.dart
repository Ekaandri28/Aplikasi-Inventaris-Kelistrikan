import 'package:flutter/material.dart';

import '../styles/detail_lemari_style.dart';

class PhysicalUnitListHeader extends StatelessWidget {
  const PhysicalUnitListHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Riwayat & Log Alat', style: DetailLemariStyle.sectionTitle),
        const SizedBox(height: 5),
        Text(
          'Histori peminjaman, kalibrasi, dan log servis',
          style: DetailLemariStyle.subtitleText,
        ),
      ],
    );
  }
}
