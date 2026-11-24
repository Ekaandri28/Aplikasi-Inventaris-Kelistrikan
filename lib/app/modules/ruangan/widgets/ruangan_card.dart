import 'package:flutter/material.dart';

import '../controllers/ruangan_controller.dart';
import '../styles/ruangan_style.dart';

class RuanganCard extends StatelessWidget {
  final RuanganData room;

  const RuanganCard({
    super.key,
    required this.room,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final statusBackground = _getStatusBackground();
    final statusBorder = _getStatusBorder();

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
                    border: Border.all(
                      color: room.iconBorder,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    room.icon,
                    size: 21,
                    color: room.iconColor,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        room.name,
                        style: RuanganStyle.roomName,
                      ),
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
                    color: statusBackground,
                    border: Border.all(
                      color: statusBorder,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Text(
                    room.status,
                    style: RuanganStyle.statusText.copyWith(
                      color: statusColor,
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
                    color: statusColor,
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
                      color: room.progressColor,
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

  Color _getStatusColor() {
    switch (room.statusType) {
      case RuanganStatusType.ready:
        return RuanganStyle.greenText;
      case RuanganStatusType.maintenance:
        return RuanganStyle.yellowText;
      case RuanganStatusType.repair:
        return RuanganStyle.redText;
    }
  }

  Color _getStatusBackground() {
    switch (room.statusType) {
      case RuanganStatusType.ready:
        return RuanganStyle.greenBackground;
      case RuanganStatusType.maintenance:
        return RuanganStyle.yellowBackground;
      case RuanganStatusType.repair:
        return RuanganStyle.redBackground;
    }
  }

  Color _getStatusBorder() {
    switch (room.statusType) {
      case RuanganStatusType.ready:
        return RuanganStyle.greenBorder;
      case RuanganStatusType.maintenance:
        return RuanganStyle.yellowBorder;
      case RuanganStatusType.repair:
        return RuanganStyle.redBorder;
    }
  }
}