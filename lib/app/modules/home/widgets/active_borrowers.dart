import 'package:flutter/material.dart';

import '../styles/active_borrowers_style.dart';

class ActiveBorrowers extends StatelessWidget {
  const ActiveBorrowers({super.key});

  static const List<Map<String, dynamic>> borrowers = [
    {
      'inisial': 'AR',
      'nama': 'Ahmad Rifai',
      'jabatan': 'Teknisi Listrik Industri',
      'jumlah': 84,
      'ketepatan': 98,
      'avatarColor': ActiveBorrowersStyle.firstAvatar,
      'avatarTextColor': Colors.white,
    },
    {
      'inisial': 'HK',
      'nama': 'Hendra Kusuma, S.Pd.',
      'jabatan': 'Guru Kejuruan Listrik SMK',
      'jumlah': 68,
      'ketepatan': 100,
      'avatarColor': ActiveBorrowersStyle.secondAvatar,
      'avatarTextColor': ActiveBorrowersStyle.secondAvatarText,
    },
    {
      'inisial': 'BS',
      'nama': 'Bambang Setiawan',
      'jabatan': 'Instruktur Otomasi Industri',
      'jumlah': 52,
      'ketepatan': 95,
      'avatarColor': ActiveBorrowersStyle.thirdAvatar,
      'avatarTextColor': ActiveBorrowersStyle.thirdAvatarText,
    },
  ];

  @override
  Widget build(BuildContext context) {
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
            children: List.generate(
              borrowers.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  bottom: index == borrowers.length - 1 ? 0 : 14,
                ),
                child: _buildBorrowerItem(
                  borrower: borrowers[index],
                  rank: index + 1,
                ),
              ),
            ),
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
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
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
    required Map<String, dynamic> borrower,
    required int rank,
  }) {
    final Color avatarColor = borrower['avatarColor'] as Color;
    final Color avatarTextColor = borrower['avatarTextColor'] as Color;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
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
                  borrower['inisial'] as String,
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
                          constraints: const BoxConstraints(
                            maxWidth: 145,
                          ),
                          child: Text(
                            borrower['nama'] as String,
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
                      borrower['jabatan'] as String,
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
                      text: '${borrower['jumlah']}x ',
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
              _buildPunctualityBadge(
                borrower['ketepatan'] as int,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRankBadge(int rank) {
    final bool isFirst = rank == 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: isFirst
            ? const Color(0xFFECFDF5)
            : ActiveBorrowersStyle.rankBackground,
        border: isFirst
            ? Border.all(
                color: const Color(0xFFA7F3D0),
                width: 1,
              )
            : null,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'Rank $rank',
        style: isFirst
            ? ActiveBorrowersStyle.firstRankText
            : ActiveBorrowersStyle.rankText,
      ),
    );
  }

  Widget _buildPunctualityBadge(int percentage) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 2,
      ),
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
