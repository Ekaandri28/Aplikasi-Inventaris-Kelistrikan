import 'package:flutter/material.dart';

import '../styles/recent_activity_style.dart';

class RecentBorrowingActivity extends StatelessWidget {
  const RecentBorrowingActivity({super.key, this.onViewAll});

  final VoidCallback? onViewAll;

  static const List<_ActivityData> _activities = [
    _ActivityData(
      initials: 'AR',
      name: 'Ahmad Rifai',
      role: 'Teknisi Listrik',
      item: 'Multimeter Digital Fluke 87',
      time: 'Hari ini, 10:15 WIB',
      status: 'Sedang Dipinjam',
      type: _ActivityType.borrowed,
    ),
    _ActivityData(
      initials: 'BS',
      name: 'Bambang Setiawan',
      role: 'Instruktur Otomasi',
      item: 'Tang Ampere Kyoritsu 2002PA',
      time: 'Kemarin, 14:30 WIB',
      status: 'Sudah Kembali',
      type: _ActivityType.returned,
    ),
    _ActivityData(
      initials: 'DW',
      name: 'Dedi Wahyudi',
      role: 'Telat Pengembalian',
      item: 'Insulation Tester Megger MIT420',
      time: 'Terlambat 2 hari',
      status: 'Terlambat',
      type: _ActivityType.late,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(),
        const SizedBox(height: RecentActivityStyle.sectionSpacing),
        ..._activities.map(
          (activity) => Padding(
            padding: const EdgeInsets.only(
              bottom: RecentActivityStyle.cardSpacing,
            ),
            child: _ActivityCard(activity: activity),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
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

// =========================
// ACTIVITY CARD
// =========================

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.activity});

  final _ActivityData activity;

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
          Expanded(child: _buildActivityInformation()),
          const SizedBox(width: 8),
          _buildStatus(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final Color backgroundColor;
    final Color textColor;

    switch (activity.type) {
      case _ActivityType.borrowed:
        backgroundColor = RecentActivityStyle.avatarOrange;
        textColor = RecentActivityStyle.avatarOrangeText;
        break;

      case _ActivityType.returned:
        backgroundColor = RecentActivityStyle.avatarGreen;
        textColor = RecentActivityStyle.avatarGreenText;
        break;

      case _ActivityType.late:
        backgroundColor = RecentActivityStyle.avatarRed;
        textColor = RecentActivityStyle.avatarRedText;
        break;
    }

    return Container(
      width: RecentActivityStyle.avatarSize,
      height: RecentActivityStyle.avatarSize,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        activity.initials,
        style: RecentActivityStyle.avatarText.copyWith(color: textColor),
      ),
    );
  }

  Widget _buildActivityInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildBorrowerName(),
        const SizedBox(height: 3),
        Text(
          activity.item,
          style: RecentActivityStyle.itemName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          activity.time,
          style: activity.type == _ActivityType.late
              ? RecentActivityStyle.time.copyWith(
                  color: RecentActivityStyle.lateText,
                  fontWeight: FontWeight.w500,
                )
              : RecentActivityStyle.time,
        ),
      ],
    );
  }

  Widget _buildBorrowerName() {
    final bool isLate = activity.type == _ActivityType.late;

    return RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: activity.name,
            style: RecentActivityStyle.borrowerName,
          ),
          const TextSpan(text: ' • '),
          TextSpan(
            text: activity.role,
            style: RecentActivityStyle.borrowerRole.copyWith(
              color: isLate
                  ? RecentActivityStyle.lateText
                  : RecentActivityStyle.subtitleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus() {
    late final Color backgroundColor;
    late final Color borderColor;
    late final Color textColor;

    switch (activity.type) {
      case _ActivityType.borrowed:
        backgroundColor = RecentActivityStyle.borrowedBackground;
        borderColor = RecentActivityStyle.borrowedBorder;
        textColor = RecentActivityStyle.borrowedText;
        break;

      case _ActivityType.returned:
        backgroundColor = RecentActivityStyle.returnedBackground;
        borderColor = RecentActivityStyle.returnedBorder;
        textColor = RecentActivityStyle.returnedText;
        break;

      case _ActivityType.late:
        backgroundColor = RecentActivityStyle.lateBackground;
        borderColor = RecentActivityStyle.lateBorder;
        textColor = RecentActivityStyle.lateText;
        break;
    }

    return Flexible(
      flex: 0,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 112),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          activity.status,
          textAlign: TextAlign.center,
          style: RecentActivityStyle.statusText.copyWith(color: textColor),
        ),
      ),
    );
  }
}

// =========================
// ACTIVITY DATA
// =========================

enum _ActivityType { borrowed, returned, late }

class _ActivityData {
  const _ActivityData({
    required this.initials,
    required this.name,
    required this.role,
    required this.item,
    required this.time,
    required this.status,
    required this.type,
  });

  final String initials;
  final String name;
  final String role;
  final String item;
  final String time;
  final String status;
  final _ActivityType type;
}
