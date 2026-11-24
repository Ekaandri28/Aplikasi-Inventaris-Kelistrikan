import 'package:flutter/material.dart';

import '../styles/scan_style.dart';

class ScanInformationCard extends StatelessWidget {
  const ScanInformationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ScanStyle.blueLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDBEAFE)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            color: ScanStyle.blue,
            size: 25,
          ),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tips Pemindaian', style: ScanStyle.informationTitle),
                SizedBox(height: 5),
                Text(
                  '1. Pastikan QR Code tidak tertutup atau rusak.\n'
                  '2. Arahkan kamera tepat ke QR Code.\n'
                  '3. Tunggu hingga kode berhasil terbaca.',
                  style: ScanStyle.informationSubtitle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
