import 'package:flutter/material.dart';

import '../styles/scan_style.dart';

class ScanHeader extends StatelessWidget {
  const ScanHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Scan Barang', style: ScanStyle.headerTitle),
              SizedBox(height: 5),
              Text(
                'Pindai QR Code untuk membaca informasi barang.',
                style: ScanStyle.headerSubtitle,
              ),
            ],
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: ScanStyle.iconDecoration,
          child: const Icon(
            Icons.qr_code_scanner_rounded,
            color: ScanStyle.primary,
            size: 25,
          ),
        ),
      ],
    );
  }
}
