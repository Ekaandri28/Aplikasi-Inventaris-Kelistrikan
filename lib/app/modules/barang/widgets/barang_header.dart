import 'package:flutter/material.dart';

import '../styles/barang_style.dart';

class BarangHeader extends StatelessWidget {
  const BarangHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: BarangStyle.headerPadding,
      decoration: BarangStyle.headerDecoration,
      child: const Center(
        child: Text(
          'Semua Data Barang',
          textAlign: TextAlign.center,
          style: BarangStyle.headerTitle,
        ),
      ),
    );
  }
}
