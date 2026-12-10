import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/active_borrowers_style.dart';
import '../controllers/home_controller.dart';

class ActiveBorrowers extends GetView<HomeController> {
  const ActiveBorrowers({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final borrowers = controller.activeBorrowers;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: ActiveBorrowersStyle.cardDecoration,
            child: Column(
              children: borrowers.isEmpty
                  ? [const Text('Belum ada data peminjam aktif.')]
                  : List.generate(borrowers.length, (index) {
                      final borrower = borrowers[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == borrowers.length - 1 ? 0 : 14,
                        ),
                        child: _buildBorrowerItem(
                          initials: borrower.initials,
                          name: borrower.borrowerName,
                          role: borrower.borrowerRole,
                          count: borrower.borrowingCount,
                          punctuality: borrower.punctualityPercentage,
                          rank: index + 1,
                        ),
                      );
                    }),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Peminjam Paling Aktif',
                style: ActiveBorrowersStyle.sectionTitle,
              ),
              SizedBox(height: 4),
              Text(
                'Akumulasi peminjaman alat sepanjang tahun 2024',
                style: ActiveBorrowersStyle.sectionSubtitle,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: ActiveBorrowersStyle.mintBackground,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: const Text(
            'Periode 2024',
            style: ActiveBorrowersStyle.periodText,
          ),
        ),
      ],
    );
  }

  Widget _buildBorrowerItem({
    required String initials,
    required String name,
    required String role,
    required int count,
    required int punctuality,
    required int rank,
  }) {
    final avatarColor = switch (rank) {
      1 => ActiveBorrowersStyle.firstAvatar,
      2 => ActiveBorrowersStyle.secondAvatar,
      _ => ActiveBorrowersStyle.thirdAvatar,
    };

    final avatarTextColor = switch (rank) {
      1 => Colors.white,
      2 => ActiveBorrowersStyle.secondAvatarText,
      _ => ActiveBorrowersStyle.thirdAvatarText,
    };

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: avatarColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: ActiveBorrowersStyle.avatarText.copyWith(
                    color: avatarTextColor,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 145),
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ActiveBorrowersStyle.borrowerName,
                          ),
                        ),
                        _buildRankBadge(rank),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      role,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ActiveBorrowersStyle.borrowerRole,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 104,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RichText(
                textAlign: TextAlign.right,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${count}x ',
                      style: ActiveBorrowersStyle.borrowingCount,
                    ),
                    const TextSpan(
                      text: 'Pinjam / Thn',
                      style: ActiveBorrowersStyle.borrowingLabel,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              _buildPunctualityBadge(punctuality),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRankBadge(int rank) {
    final first = rank == 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: first
            ? const Color(0xFFECFDF5)
            : ActiveBorrowersStyle.rankBackground,
        border: first ? Border.all(color: const Color(0xFFA7F3D0)) : null,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'Rank $rank',
        style: first
            ? ActiveBorrowersStyle.firstRankText
            : ActiveBorrowersStyle.rankText,
      ),
    );
  }

  Widget _buildPunctualityBadge(int percentage) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: ActiveBorrowersStyle.mintBackground,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        '$percentage% Tepat Waktu',
        textAlign: TextAlign.center,
        style: ActiveBorrowersStyle.punctualityText,
      ),
    );
  }
}
