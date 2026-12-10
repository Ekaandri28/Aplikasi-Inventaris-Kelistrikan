import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../styles/popular_items_style.dart';
import '../controllers/home_controller.dart';

class PopularItems extends GetView<HomeController> {
  const PopularItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = controller.popularItems;
      final selectedPeriod = controller.selectedPeriod.value;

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
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Ranking Alat Populer',
                        style: PopularItemsStyle.cardTitle,
                      ),
                    ),
                    _buildPeriodSelector(selectedPeriod),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: PopularItemsStyle.borderColor,
                ),
                const SizedBox(height: 12),
                if (items.isEmpty)
                  const Center(child: Text('Belum ada data peminjaman.'))
                else
                  ...List.generate(items.length, (index) {
                    final item = items[index];
                    final color = index == 2
                        ? PopularItemsStyle.orangeColor
                        : PopularItemsStyle.tealColor;

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == items.length - 1 ? 0 : 14,
                      ),
                      child: _buildRankingItem(
                        index: index,
                        name: item.itemName,
                        count: item.borrowCount,
                        percentage: item.percentage,
                        color: color,
                      ),
                    );
                  }),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPeriodSelector(String selectedPeriod) {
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
          final selected = selectedPeriod == period;

          return GestureDetector(
            onTap: () => controller.changePeriod(period),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: selected
                    ? PopularItemsStyle.darkTealColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                period,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF4B5563),
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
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
    required String name,
    required int count,
    required double percentage,
    required Color color,
  }) {
    final progress = (percentage / 100).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${index + 1}. $name',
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
                    text: '${count}x ',
                    style: PopularItemsStyle.itemCount.copyWith(color: color),
                  ),
                  TextSpan(
                    text: '(${percentage.toStringAsFixed(0)}%)',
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
            value: progress,
            minHeight: 8,
            backgroundColor: PopularItemsStyle.backgroundColor,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
