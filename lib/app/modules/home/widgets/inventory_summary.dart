import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../styles/home_style.dart';

class InventorySummary extends GetView<HomeController> {
  const InventorySummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.inventorySummary.value;

      if (data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFECFDF5)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 12),
            const Divider(color: Color(0xFFF3F4F6), height: 1),
            const SizedBox(height: 12),
            _buildRadarSection(
              totalBorrowers: data.totalBorrowers,
              condition: data.goodConditionPercentage,
              borrowed: data.activeLoans,
              overdue: data.overdueLoans,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MiniSummary(
                    title: 'Peminjam',
                    value: '${data.totalBorrowers}',
                    unit: 'Orang',
                    backgroundColor: const Color(0xFFF0FAF7),
                    borderColor: const Color(0xFFF0FDFA),
                    valueColor: const Color(0xFF1CA393),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _MiniSummary(
                    title: 'Dipinjam',
                    value: '${data.activeLoans}',
                    unit: 'Unit',
                    backgroundColor: const Color(0xFFFFF7ED),
                    borderColor: const Color(0xFFFFEDD5),
                    valueColor: const Color(0xFFF97316),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _MiniSummary(
                    title: 'Kondisi Baik',
                    value: data.goodConditionPercentage.toStringAsFixed(0),
                    unit: '%',
                    backgroundColor: const Color(0xFFF0FDF4),
                    borderColor: const Color(0xFFD1FAE5),
                    valueColor: const Color(0xFF10B981),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _MiniSummary(
                    title: 'Terlambat',
                    value: '${data.overdueLoans}',
                    unit: 'Kasus',
                    backgroundColor: const Color(0xFFFEF2F2),
                    borderColor: const Color(0xFFFEE2E2),
                    valueColor: const Color(0xFFEF4444),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xFFF0FDFA),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.analytics_outlined,
            size: 16,
            color: HomeStyle.primary,
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Analisis & Status Peminjaman',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2937),
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Sebaran metrik operasional alat',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE6F8F2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 3, backgroundColor: Color(0xFF199885)),
              SizedBox(width: 5),
              Text(
                'Live Monitoring',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF199885),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRadarSection({
    required int totalBorrowers,
    required double condition,
    required int borrowed,
    required int overdue,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final chartSize = math.min(190.0, width * 0.52);
        final labelWidth = math.min(76.0, width * 0.24);

        const topHeight = 46.0;
        const bottomHeight = 46.0;
        const gap = 8.0;

        final height = topHeight + chartSize + bottomHeight + gap * 2;
        final sideTop = topHeight + gap + (chartSize - 46) / 2;

        return SizedBox(
          width: width,
          height: height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: topHeight + gap,
                child: SizedBox(
                  width: chartSize,
                  height: chartSize,
                  child: CustomPaint(
                    painter: RadarChartPainter(
                      values: [
                        (totalBorrowers / 30).clamp(
                          0.0,
                          1.0,
                        ), // Atas: Total Peminjam
                        (borrowed / 10).clamp(0.0, 1.0), // Kanan: Dipinjam
                        (overdue / 5).clamp(0.0, 1.0), // Bawah: Terlambat
                        (condition / 100).clamp(0.0, 1.0), // Kiri: Kondisi Baik
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: _RadarLabel(
                    title: 'Total Peminjam',
                    value: '$totalBorrowers Orang',
                    width: labelWidth,
                    valueColor: const Color(0xFF0F172A),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: sideTop,
                child: _RadarLabel(
                  title: 'Kondisi Baik',
                  value: '${condition.toStringAsFixed(0)}%',
                  width: labelWidth,
                  valueColor: const Color(0xFF0D9488),
                ),
              ),
              Positioned(
                right: 0,
                top: sideTop,
                child: _RadarLabel(
                  title: 'Dipinjam',
                  value: '$borrowed Unit',
                  width: labelWidth,
                  valueColor: const Color(0xFFC2410C),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: _RadarLabel(
                    title: 'Terlambat',
                    value: '$overdue Kasus',
                    width: labelWidth,
                    valueColor: const Color(0xFFDC2626),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RadarLabel extends StatelessWidget {
  const _RadarLabel({
    required this.title,
    required this.value,
    required this.width,
    required this.valueColor,
  });

  final String title;
  final String value;
  final double width;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: Color(0xFF334155),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniSummary extends StatelessWidget {
  const _MiniSummary({
    required this.title,
    required this.value,
    required this.unit,
    required this.backgroundColor,
    required this.borderColor,
    required this.valueColor,
  });

  final String title;
  final String value;
  final String unit;
  final Color backgroundColor;
  final Color borderColor;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 57),
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: valueColor,
                  ),
                ),
              ),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  unit,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RadarChartPainter extends CustomPainter {
  const RadarChartPainter({required this.values});

  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.46;

    final gridPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final axisPaint = Paint()
      ..color = const Color(0xFFD1D5DB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final fillPaint = Paint()..color = const Color(0x330D9488);

    final outlinePaint = Paint()
      ..color = const Color(0xFF0D9488)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round;

    final angles = List.generate(
      4,
      (index) => -math.pi / 2 + index * math.pi / 2,
    );

    for (final level in [0.25, 0.50, 0.75, 1.0]) {
      final points = angles.map((angle) {
        return Offset(
          center.dx + math.cos(angle) * radius * level,
          center.dy + math.sin(angle) * radius * level,
        );
      }).toList();

      final path = Path()..moveTo(points.first.dx, points.first.dy);

      for (var i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }

      path.close();
      canvas.drawPath(path, gridPaint);
    }

    for (final angle in angles) {
      canvas.drawLine(
        center,
        Offset(
          center.dx + math.cos(angle) * radius,
          center.dy + math.sin(angle) * radius,
        ),
        axisPaint,
      );
    }

    final dataPoints = List.generate(4, (index) {
      final value = values[index].clamp(0.0, 1.0);
      return Offset(
        center.dx + math.cos(angles[index]) * radius * value,
        center.dy + math.sin(angles[index]) * radius * value,
      );
    });

    final path = Path()..moveTo(dataPoints.first.dx, dataPoints.first.dy);

    for (var i = 1; i < dataPoints.length; i++) {
      path.lineTo(dataPoints[i].dx, dataPoints[i].dy);
    }

    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, outlinePaint);

    const colors = [
      Color(0xFF0D9488),
      Color(0xFFF97316),
      Color(0xFFDC2626),
      Color(0xFF10B981),
    ];

    for (var i = 0; i < dataPoints.length; i++) {
      canvas.drawCircle(dataPoints[i], 4, Paint()..color = Colors.white);
      canvas.drawCircle(dataPoints[i], 2.8, Paint()..color = colors[i]);
    }

    canvas.drawCircle(center, 3, Paint()..color = const Color(0xFF0D9488));
  }

  @override
  bool shouldRepaint(covariant RadarChartPainter oldDelegate) {
    return !listEquals(oldDelegate.values, values);
  }
}
