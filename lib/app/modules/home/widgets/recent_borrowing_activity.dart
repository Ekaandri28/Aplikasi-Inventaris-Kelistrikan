import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/recent_activity_style.dart';
import '../controllers/home_controller.dart';

class RecentBorrowingActivity extends GetView<HomeController> {
  const RecentBorrowingActivity({super.key, this.onViewAll});

  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final activities = controller.recentActivities.take(3).toList();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(),
          const SizedBox(height: RecentActivityStyle.sectionSpacing),
          if (activities.isEmpty)
            const Text('Belum ada aktivitas peminjaman.')
          else
            ...activities.map(
              (activity) => Padding(
                padding: const EdgeInsets.only(
                  bottom: RecentActivityStyle.cardSpacing,
                ),
                child: _ActivityCard(
                  name: activity.borrowerName,
                  role: activity.borrowerRole,
                  item: activity.itemName,
                  idEquipment: activity.idEquipment,
                  time: activity.activityTime,
                  status: activity.status,
                  initials: _getInitials(activity.borrowerName),
                ),
              ),
            ),
        ],
      );
    });
  }

  String _getInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) return '?';

    return parts.take(2).map((part) => part[0].toUpperCase()).join();
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Aktivitas Peminjaman Terbaru',
                style: RecentActivityStyle.title,
              ),
              SizedBox(height: 4),
              Text(
                'Catatan riwayat transaksi peminjam terkini',
                style: RecentActivityStyle.subtitle,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: onViewAll,
          borderRadius: BorderRadius.circular(8),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Text('Lihat Semua', style: RecentActivityStyle.viewAll),
          ),
        ),
      ],
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.name,
    required this.role,
    required this.item,
    required this.idEquipment,
    required this.time,
    required this.status,
    required this.initials,
  });

  final String name;
  final String role;
  final String item;
  final String? idEquipment;
  final String time;
  final String status;
  final String initials;

  bool get isLate => status == 'Terlambat';
  bool get isReturned => status == 'Dikembalikan';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(RecentActivityStyle.cardPadding),
      decoration: RecentActivityStyle.cardDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAvatar(),
          const SizedBox(width: 12),
          Expanded(child: _buildInformation()),
          const SizedBox(width: 8),
          _buildStatus(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final backgroundColor = isLate
        ? RecentActivityStyle.avatarRed
        : isReturned
        ? RecentActivityStyle.avatarGreen
        : RecentActivityStyle.avatarOrange;

    final textColor = isLate
        ? RecentActivityStyle.avatarRedText
        : isReturned
        ? RecentActivityStyle.avatarGreenText
        : RecentActivityStyle.avatarOrangeText;

    return Container(
      width: RecentActivityStyle.avatarSize,
      height: RecentActivityStyle.avatarSize,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: RecentActivityStyle.avatarText.copyWith(color: textColor),
      ),
    );
  }

  Widget _buildInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          text: TextSpan(
            children: [
              TextSpan(text: name, style: RecentActivityStyle.borrowerName),
              const TextSpan(text: ' • '),
              TextSpan(
                text: role,
                style: RecentActivityStyle.borrowerRole.copyWith(
                  color: isLate
                      ? RecentActivityStyle.lateText
                      : RecentActivityStyle.subtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 3),
        Text(
          item,
          style: RecentActivityStyle.itemName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (idEquipment != null && idEquipment!.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            idEquipment!,
            style: RecentActivityStyle.time,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        const SizedBox(height: 3),
        Text(
          time,
          style: isLate
              ? RecentActivityStyle.time.copyWith(
                  color: RecentActivityStyle.lateText,
                  fontWeight: FontWeight.w500,
                )
              : RecentActivityStyle.time,
        ),
      ],
    );
  }

  Widget _buildStatus() {
    final backgroundColor = isLate
        ? RecentActivityStyle.lateBackground
        : isReturned
        ? RecentActivityStyle.returnedBackground
        : RecentActivityStyle.borrowedBackground;

    final borderColor = isLate
        ? RecentActivityStyle.lateBorder
        : isReturned
        ? RecentActivityStyle.returnedBorder
        : RecentActivityStyle.borrowedBorder;

    final textColor = isLate
        ? RecentActivityStyle.lateText
        : isReturned
        ? RecentActivityStyle.returnedText
        : RecentActivityStyle.borrowedText;

    return Flexible(
      flex: 0,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 112),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: RecentActivityStyle.statusText.copyWith(color: textColor),
        ),
      ),
    );
  }
}
