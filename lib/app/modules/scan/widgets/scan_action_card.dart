import 'package:flutter/material.dart';

import '../styles/scan_style.dart';

class ScanActionCard extends StatelessWidget {
  final VoidCallback onScan;

  const ScanActionCard({super.key, required this.onScan});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: ScanStyle.scanCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.qr_code_2_rounded,
                  color: ScanStyle.white,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scan QR Barang',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: ScanStyle.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Arahkan kamera ke QR Code barang.',
                      style: TextStyle(fontSize: 11, color: Color(0xFFD1FAE5)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            height: 145,
            decoration: BoxDecoration(
              color: ScanStyle.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.qr_code_scanner_rounded,
              color: ScanStyle.primary,
              size: 100,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: onScan,
              icon: const Icon(Icons.camera_alt_rounded, size: 19),
              label: const Text(
                'Mulai Scan QR',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ScanStyle.white,
                foregroundColor: ScanStyle.primaryDark,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Pastikan QR Code terlihat jelas oleh kamera.',
              style: TextStyle(fontSize: 11, color: Color(0xFFD1FAE5)),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
