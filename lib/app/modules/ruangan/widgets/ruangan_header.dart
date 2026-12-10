import 'package:flutter/material.dart';

import '../styles/ruangan_style.dart';

class RuanganHeader extends StatelessWidget {
  const RuanganHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: RuanganStyle.headerDecoration,
      child: const Center(
        child: Text(
          'Daftar Ruangan',
          textAlign: TextAlign.center,
          style: RuanganStyle.headerTitle,
        ),
      ),
    );
  }
}
