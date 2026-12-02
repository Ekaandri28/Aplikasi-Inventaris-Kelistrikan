import 'package:flutter/material.dart';

import '../controllers/ruangan_controller.dart';
import '../styles/ruangan_style.dart';

class RuanganCard extends StatelessWidget {
  final RuanganData room;

  const RuanganCard({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    final availabilityColor = _getAvailabilityColor();
    final availabilityBackground = _getAvailabilityBackground();
    final availabilityBorder = _getAvailabilityBorder();
    final availabilityLabel = _getAvailabilityLabel();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(RuanganStyle.cardPadding),
        decoration: RuanganStyle.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================
            // ROOM INFORMATION
            // =========================

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: room.iconBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: room.iconBorder, width: 1),
                  ),
                  child: Icon(room.icon, size: 21, color: room.iconColor),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(room.name, style: RuanganStyle.roomName),
                      const SizedBox(height: 2),
                      Text(
                        room.description,
                        style: RuanganStyle.roomDescription,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: availabilityBackground,
                    border: Border.all(color: availabilityBorder, width: 1),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Text(
                    availabilityLabel,
                    style: RuanganStyle.statusText.copyWith(
                      color: availabilityColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // =========================
            // AVAILABILITY
            // =========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ketersediaan Unit Alat',
                  style: RuanganStyle.availabilityLabel,
                ),
                Text(
                  '${room.available} / ${room.total} Unit (${room.percentage}%)',
                  style: RuanganStyle.availabilityValue.copyWith(
                    color: availabilityColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            ClipRRect(
              borderRadius: BorderRadius.circular(9999),
              child: Container(
                width: double.infinity,
                height: 6,
                color: RuanganStyle.progressBackground,
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: room.total == 0
                      ? 0
                      : room.available / room.total,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: availabilityColor,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // =========================
            // PERSON IN CHARGE
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 8),
              decoration: RuanganStyle.dividerDecoration,
              child: Text(
                'PJ: ${room.personInCharge}',
                style: RuanganStyle.personInCharge,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getAvailabilityLabel() {
    final percentage = room.percentage;

    if (percentage == 100) return 'Lengkap';
    if (percentage >= 70) return 'Hampir Lengkap';
    return 'Ketersediaan Rendah';
  }

  Color _getAvailabilityColor() {
    final percentage = room.percentage;

    if (percentage == 100) return RuanganStyle.greenText;
    if (percentage >= 70) return RuanganStyle.orangeText;
    return RuanganStyle.redText;
  }

  Color _getAvailabilityBackground() {
    final percentage = room.percentage;

    if (percentage == 100) return RuanganStyle.greenBackground;
    if (percentage >= 70) return RuanganStyle.orangeBackground;
    return RuanganStyle.redBackground;
  }

  Color _getAvailabilityBorder() {
    final percentage = room.percentage;

    if (percentage == 100) return RuanganStyle.greenBorder;
    if (percentage >= 70) return RuanganStyle.orangeBorder;
    return RuanganStyle.redBorder;
  }
}
