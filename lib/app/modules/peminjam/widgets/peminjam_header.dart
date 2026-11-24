import 'package:flutter/material.dart';

import '../styles/peminjam_style.dart';

class PeminjamHeader extends StatelessWidget {
  const PeminjamHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: const BoxDecoration(
        color: PeminjamStyle.primary,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(32),
        ),
      ),
      child: const Center(
        child: Text(
          'Data Peminjaman',
          style: PeminjamStyle.headerTitle,
        ),
      ),
    );
  }
}
