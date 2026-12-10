import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class InventoryChart extends GetView<HomeController> {
  const InventoryChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.inventorySummary.value;

      if (data == null) return const SizedBox.shrink();

      final ready = data.readyUnits;
      final maintenance = data.maintenanceUnits;
      final readyPercentage = data.readyPercentage;
      final maintenancePercentage = data.maintenancePercentage;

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
              border: Border.all(color: const Color(0x99ECFDF5)),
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
                      child: Text(
                        '${readyPercentage.toStringAsFixed(1)}% Ready',
                        style: const TextStyle(
                          color: Color(0xFF199885),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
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
                              ready: ready,
                              maintenance: maintenance,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${readyPercentage.toStringAsFixed(0)}%',
                                style: const TextStyle(
                                  color: Color(0xFF1F2937),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Text(
                                'READY',
                                style: TextStyle(
                                  color: Color(0xFF0D9488),
                                  fontSize: 8,
                                  fontWeight: FontWeight.w700,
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
                            title: 'Ready',
                            jumlah: ready,
                            persentase: readyPercentage,
                          ),
                          const SizedBox(height: 8),
                          _buildLegend(
                            color: const Color(0xFFF43F5E),
                            title: 'Maintenance',
                            jumlah: maintenance,
                            persentase: maintenancePercentage,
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
    });
  }

  Widget _buildLegend({
    required Color color,
    required String title,
    required int jumlah,
    required double persentase,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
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
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '${persentase.toStringAsFixed(1)}%',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  const _DonutChartPainter({required this.ready, required this.maintenance});

  final int ready;
  final int maintenance;

  @override
  void paint(Canvas canvas, Size size) {
    final total = ready + maintenance;

    if (total == 0) return;

    final rect = Rect.fromLTWH(5, 5, size.width - 10, size.height - 10);
    final values = [ready, maintenance];
    const colors = [Color(0xFF10B981), Color(0xFFF43F5E)];

    var startAngle = -math.pi / 2;

    for (var i = 0; i < values.length; i++) {
      if (values[i] == 0) continue;

      final sweepAngle = values[i] / total * 2 * math.pi;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.ready != ready || oldDelegate.maintenance != maintenance;
  }
}
