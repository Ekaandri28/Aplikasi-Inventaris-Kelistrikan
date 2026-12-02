
import 'dart:math' as math;

import 'package:flutter/material.dart';

class StatusDonutChart extends StatelessWidget {
  final int total;
  final int siapPakai;
  final int dipinjam;
  final int perawatan;

  const StatusDonutChart({
    super.key,
    required this.total,
    required this.siapPakai,
    required this.dipinjam,
    required this.perawatan,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 116,
      height: 116,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(116, 116),
            painter: _DonutPainter(
              siapPakai: siapPakai,
              dipinjam: dipinjam,
              perawatan: perawatan,
              total: total,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$total',
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  height: 1,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Total Alat',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final int siapPakai;
  final int dipinjam;
  final int perawatan;
  final int total;

  _DonutPainter({
    required this.siapPakai,
    required this.dipinjam,
    required this.perawatan,
    required this.total,
  });

  static const double strokeWidth = 11;
  static const double segmentGap = 0.035;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final backgroundPaint = Paint()
      ..color = const Color(0xFFF1F5F9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, backgroundPaint);

    if (total <= 0) return;

    final segments = [
      (siapPakai, const Color(0xFF10B981)),
      (dipinjam, const Color(0xFFF59E0B)),
      (perawatan, const Color(0xFFF43F5E)),
    ];

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    double startAngle = -math.pi / 2;

    for (final segment in segments) {
      final value = segment.$1;
      final color = segment.$2;

      if (value <= 0) continue;

      final sweepAngle = (value / total) * 2 * math.pi;
      final adjustedSweep = math.max(0.0, sweepAngle - segmentGap);

      paint.color = color;

      canvas.drawArc(
        rect,
        startAngle,
        adjustedSweep,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.siapPakai != siapPakai ||
        oldDelegate.dipinjam != dipinjam ||
        oldDelegate.perawatan != perawatan ||
        oldDelegate.total != total;
  }
}
