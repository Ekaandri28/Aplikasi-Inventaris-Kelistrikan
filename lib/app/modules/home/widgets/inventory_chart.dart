import 'dart:math' as math;

import 'package:flutter/material.dart';

class InventoryChart extends StatelessWidget {
  const InventoryChart({super.key});

  @override
  Widget build(BuildContext context) {
    const tersedia = 10;
    const rusak = 2;
    const total = tersedia + rusak;

    final persentaseTersedia = tersedia / total * 100;
    final persentaseRusak = rusak / total * 100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Grafik & Visualisasi Data',
          style: TextStyle(
            color: Color(0xFF111827),
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.38,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0x99ECFDF5), width: 1),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0C000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Ketersediaan Peralatan Listrik',
                      style: TextStyle(
                        color: Color(0xFF1F2937),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        height: 1.33,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F8F2),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF199885),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${persentaseTersedia.toStringAsFixed(1)}% Aktif',
                          style: const TextStyle(
                            color: Color(0xFF199885),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  SizedBox(
                    width: 96,
                    height: 96,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(96, 96),
                          painter: _DonutChartPainter(
                            tersedia: tersedia,
                            rusak: rusak,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${persentaseTersedia.toStringAsFixed(0)}%',
                              style: const TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                            ),
                            const Text(
                              'SIAP',
                              style: TextStyle(
                                color: Color(0xFF0D9488),
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                height: 1.5,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _buildLegend(
                          color: const Color(0xFF10B981),
                          backgroundColor: const Color(0xB2F9FAFB),
                          title: 'Tersedia',
                          jumlah: tersedia,
                          persentase: persentaseTersedia,
                        ),
                        const SizedBox(height: 8),
                        _buildLegend(
                          color: const Color(0xFFF43F5E),
                          backgroundColor: const Color(0x7FFEF2F2),
                          title: 'Rusak',
                          jumlah: rusak,
                          persentase: persentaseRusak,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegend({
    required Color color,
    required Color backgroundColor,
    required String title,
    required int jumlah,
    required double persentase,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              '$title ($jumlah Unit)',
              style: const TextStyle(
                color: Color(0xFF374151),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 1.33,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${persentase.toStringAsFixed(1)}%',
            style: TextStyle(
              color: title == 'Rusak'
                  ? const Color(0xFFF43F5E)
                  : const Color(0xFF1F2937),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 1.33,
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final int tersedia;
  final int rusak;

  const _DonutChartPainter({required this.tersedia, required this.rusak});

  @override
  void paint(Canvas canvas, Size size) {
    final total = tersedia + rusak;

    if (total == 0) return;

    final rect = Rect.fromLTWH(5, 5, size.width - 10, size.height - 10);

    final tersediaAngle = tersedia / total * 2 * math.pi;
    final rusakAngle = rusak / total * 2 * math.pi;

    const startAngle = -math.pi / 2;

    final tersediaPaint = Paint()
      ..color = const Color(0xFF10B981)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final rusakPaint = Paint()
      ..color = const Color(0xFFF43F5E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, tersediaAngle, false, tersediaPaint);

    canvas.drawArc(
      rect,
      startAngle + tersediaAngle,
      rusakAngle,
      false,
      rusakPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.tersedia != tersedia || oldDelegate.rusak != rusak;
  }
}
