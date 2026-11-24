import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../styles/home_style.dart';

class InventorySummary extends StatelessWidget {
  const InventorySummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE8F5F1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================
          // HEADER
          // =========================
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9FAF6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.add_circle_outline_rounded,
                  color: HomeStyle.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Analisis & Status Peminjaman',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: HomeStyle.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Sebaran metrik operasional alat',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: HomeStyle.textSecondary,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F8F3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      color: Color(0xFF0D9488),
                      size: 7,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Live Monitoring',
                      style: TextStyle(
                        color: Color(0xFF0D9488),
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          const Divider(
            color: Color(0xFFF0F2F2),
            height: 1,
          ),

          const SizedBox(height: 12),

          // =========================
          // RADAR CHART RESPONSIVE
          // =========================
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              final chartSize = math.min(
                220.0,
                width * 0.62,
              );

              final labelWidth = math.min(
                88.0,
                width * 0.27,
              );

              const chartTop = 32.0;
              const bottomLabelHeight = 46.0;

              final sectionHeight =
                  chartTop + chartSize + bottomLabelHeight + 8;

              return SizedBox(
                height: sectionHeight,
                width: width,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Grafik radar di tengah
                    Positioned(
                      top: chartTop,
                      left: (width - chartSize) / 2,
                      child: SizedBox(
                        width: chartSize,
                        height: chartSize,
                        child: const CustomPaint(
                          painter: RadarChartPainter(),
                        ),
                      ),
                    ),

                    // Total peminjam
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: _RadarLabel(
                          title: 'Total Peminjam',
                          value: '24 Orang',
                          color: const Color(0xFFCBD5E1),
                          width: 130,
                          alignment: CrossAxisAlignment.center,
                        ),
                      ),
                    ),

                    // Dipinjam
                    Positioned(
                      left: 0,
                      top: chartTop + chartSize * 0.25,
                      child: _RadarLabel(
                        title: 'Dipinjam',
                        value: '6 Unit',
                        color: HomeStyle.orange,
                        valueColor: const Color(0xFFEA580C),
                        width: labelWidth,
                      ),
                    ),

                    // Tepat waktu
                    Positioned(
                      right: 0,
                      top: chartTop + chartSize * 0.25,
                      child: _RadarLabel(
                        title: 'Tepat Waktu',
                        value: '95%',
                        color: const Color(0xFF99F6E4),
                        valueColor: HomeStyle.primary,
                        width: labelWidth,
                      ),
                    ),

                    // Kondisi baik
                    Positioned(
                      left: 0,
                      top: chartTop + chartSize * 0.68,
                      child: _RadarLabel(
                        title: 'Kondisi Baik',
                        value: '96%',
                        color: const Color(0xFF99F6E4),
                        valueColor: HomeStyle.primary,
                        width: labelWidth,
                      ),
                    ),

                    // Dikembalikan
                    Positioned(
                      right: 0,
                      top: chartTop + chartSize * 0.68,
                      child: _RadarLabel(
                        title: 'Dikembalikan',
                        value: '18 Unit',
                        color: const Color(0xFFCBD5E1),
                        width: labelWidth,
                      ),
                    ),

                    // Jatuh tempo
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: _RadarLabel(
                          title: 'Jatuh Tempo',
                          value: '1 Kasus',
                          color: const Color(0xFFFCA5A5),
                          valueColor: HomeStyle.red,
                          width: 114,
                          alignment: CrossAxisAlignment.center,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 14),

          // =========================
          // MINI SUMMARY
          // =========================
          Row(
            children: const [
              Expanded(
                child: _MiniSummary(
                  title: 'Peminjam',
                  value: '24',
                  unit: 'Orang',
                  background: Color(0xFFEFFAF7),
                  valueColor: HomeStyle.primary,
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: _MiniSummary(
                  title: 'Dipinjam',
                  value: '6',
                  unit: 'Unit',
                  background: Color(0xFFFFF5EB),
                  valueColor: Color(0xFFEA580C),
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: _MiniSummary(
                  title: 'Kembali',
                  value: '18',
                  unit: 'Unit',
                  background: Color(0xFFECFDF5),
                  valueColor: Color(0xFF059669),
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: _MiniSummary(
                  title: 'Tempo',
                  value: '1',
                  unit: 'Kasus',
                  background: Color(0xFFFFF1F2),
                  valueColor: HomeStyle.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =====================================================
// RADAR LABEL
// =====================================================

class _RadarLabel extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final Color? valueColor;
  final double width;
  final CrossAxisAlignment alignment;

  const _RadarLabel({
    required this.title,
    required this.value,
    required this.color,
    this.valueColor,
    required this.width,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: color,
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF475569),
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? HomeStyle.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// MINI SUMMARY
// =====================================================

class _MiniSummary extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final Color background;
  final Color valueColor;

  const _MiniSummary({
    required this.title,
    required this.value,
    required this.unit,
    required this.background,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 57,
      ),
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 2,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: HomeStyle.textSecondary,
              fontSize: 9,
            ),
          ),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      color: valueColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const WidgetSpan(
                    child: SizedBox(width: 3),
                  ),
                  TextSpan(
                    text: unit,
                    style: TextStyle(
                      color: valueColor,
                      fontSize: 8,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// RADAR CHART PAINTER
// =====================================================

class RadarChartPainter extends CustomPainter {
  const RadarChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = math.min(
          size.width,
          size.height,
        ) *
        0.43;

    const sides = 6;

    Offset point(int index, double scale) {
      final angle = -math.pi / 2 + (2 * math.pi * index / sides);

      return Offset(
        center.dx + radius * scale * math.cos(angle),
        center.dy + radius * scale * math.sin(angle),
      );
    }

    // GRID RADAR
    final gridPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (int level = 1; level <= 4; level++) {
      final scale = level / 4;
      final path = Path();

      for (int i = 0; i < sides; i++) {
        final p = point(i, scale);

        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }

      path.close();
      canvas.drawPath(path, gridPaint);
    }

    // GARIS SUMBU PUTUS-PUTUS
    final axisPaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < sides; i++) {
      _drawDashedLine(
        canvas,
        center,
        point(i, 1),
        axisPaint,
      );
    }

    // DATA RADAR
    const values = [
      0.82,
      0.90,
      0.82,
      0.70,
      0.90,
      0.82,
    ];

    final radarPath = Path();

    for (int i = 0; i < sides; i++) {
      final p = point(i, values[i]);

      if (i == 0) {
        radarPath.moveTo(p.dx, p.dy);
      } else {
        radarPath.lineTo(p.dx, p.dy);
      }
    }

    radarPath.close();

    // AREA TRANSPARAN
    final fillPaint = Paint()
      ..color = const Color(0x5534BDB2)
      ..style = PaintingStyle.fill;

    canvas.drawPath(radarPath, fillPaint);

    // GARIS RADAR
    final borderPaint = Paint()
      ..color = const Color(0xFF0D9488)
      ..strokeWidth = 2.8
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(radarPath, borderPaint);

    // TITIK INDIKATOR
    for (int i = 0; i < sides; i++) {
      final p = point(i, values[i]);

      final pointColor = i == 3
          ? const Color(0xFFEF4444)
          : i == 5
              ? const Color(0xFFF97316)
              : const Color(0xFF0D9488);

      canvas.drawCircle(
        p,
        5.5,
        Paint()..color = Colors.white,
      );

      canvas.drawCircle(
        p,
        5.5,
        Paint()
          ..color = pointColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint,
  ) {
    const dashLength = 4.0;
    const gapLength = 4.0;

    final difference = end - start;
    final distance = difference.distance;
    final direction = difference / distance;

    double current = 0;

    while (current < distance) {
      final next = math.min(
        current + dashLength,
        distance,
      );

      canvas.drawLine(
        start + direction * current,
        start + direction * next,
        paint,
      );

      current += dashLength + gapLength;
    }
  }

  @override
  bool shouldRepaint(covariant RadarChartPainter oldDelegate) {
    return false;
  }
}