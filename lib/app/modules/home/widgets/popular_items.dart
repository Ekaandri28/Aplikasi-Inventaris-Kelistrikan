import 'package:flutter/material.dart';

import '../styles/popular_items_style.dart';

class PopularItems extends StatefulWidget {
  const PopularItems({super.key});

  @override
  State<PopularItems> createState() => _PopularItemsState();
}

class _PopularItemsState extends State<PopularItems> {
  String selectedPeriod = 'Mingguan';

  final List<Map<String, dynamic>> items = [
    {
      'nama': 'Multimeter Digital Sanwa CD800a',
      'jumlah': 28,
      'persentase': 92,
      'warna': PopularItemsStyle.tealColor,
    },
    {
      'nama': 'Tang Ampere Kyoritsu 2002PA',
      'jumlah': 21,
      'persentase': 75,
      'warna': PopularItemsStyle.tealColor,
    },
    {
      'nama': 'Earth Resistance Tester Megger',
      'jumlah': 16,
      'persentase': 58,
      'warna': PopularItemsStyle.orangeColor,
    },
    {
      'nama': 'Osiloskop Digital Rigol',
      'jumlah': 11,
      'persentase': 40,
      'warna': PopularItemsStyle.tealColor,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Barang Paling Sering Dipinjam',
          style: PopularItemsStyle.sectionTitle,
        ),
        const SizedBox(height: 4),
        const Text(
          'Frekuensi peminjaman alat kelistrikan',
          style: PopularItemsStyle.sectionSubtitle,
        ),
        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: PopularItemsStyle.cardDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCardHeader(),

              const SizedBox(height: 12),

              ...List.generate(
                items.length,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    bottom: index == items.length - 1 ? 0 : 14,
                  ),
                  child: _buildRankingItem(
                    index: index,
                    item: items[index],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCardHeader() {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Ranking Alat Populer',
                style: PopularItemsStyle.cardTitle,
              ),
            ),
            _buildPeriodSelector(),
          ],
        ),
        const SizedBox(height: 12),
        const Divider(
          height: 1,
          thickness: 1,
          color: PopularItemsStyle.borderColor,
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    const periods = ['Harian', 'Mingguan', 'Bulanan'];

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: PopularItemsStyle.backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: periods.map((period) {
          final isSelected = selectedPeriod == period;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedPeriod = period;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? PopularItemsStyle.darkTealColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                period,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : const Color(0xFF4B5563),
                  fontSize: 10,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRankingItem({
    required int index,
    required Map<String, dynamic> item,
  }) {
    final Color color = item['warna'] as Color;
    final int jumlah = item['jumlah'] as int;
    final int persentase = item['persentase'] as int;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${index + 1}. ${item['nama']}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: PopularItemsStyle.itemName,
              ),
            ),
            const SizedBox(width: 8),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '${jumlah}x ',
                    style: PopularItemsStyle.itemCount.copyWith(
                      color: color,
                    ),
                  ),
                  TextSpan(
                    text: '($persentase%)',
                    style: PopularItemsStyle.itemPercentage.copyWith(
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        ClipRRect(
          borderRadius: BorderRadius.circular(9999),
          child: LinearProgressIndicator(
            value: persentase / 100,
            minHeight: 8,
            backgroundColor: PopularItemsStyle.backgroundColor,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}