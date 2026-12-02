import 'package:flutter/material.dart';

import '../styles/barang_style.dart';

class InventoryConditionCard extends StatelessWidget {
  const InventoryConditionCard({
    super.key,
    this.total = 48,
    this.ready = 38,
    this.borrowed = 7,
    this.service = 3,
  });

  final int total;
  final int ready;
  final int borrowed;
  final int service;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(BarangStyle.summaryPadding),
        decoration: BoxDecoration(
          color: BarangStyle.white,
          borderRadius: BorderRadius.circular(BarangStyle.summaryRadius),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 12),
            _buildProgressBar(),
            const SizedBox(height: 12),
            _buildCategoryCards(),
          ],
        ),
      ),
    );
  }

  // =========================
  // HEADER
  // =========================

  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(
          Icons.inventory_2_outlined,
          size: 20,
          color: BarangStyle.primary,
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('Inventaris Alat', style: BarangStyle.summaryHeading),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(
            color: BarangStyle.totalBadgeBackground,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: Text('$total UNIT', style: BarangStyle.totalBadge),
        ),
      ],
    );
  }

  // =========================
  // PROGRESS BAR
  // =========================

  Widget _buildProgressBar() {
    final int calculatedTotal = ready + borrowed + service;

    if (calculatedTotal <= 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(9999),
        child: Container(height: 10, color: BarangStyle.progressBackground),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(9999),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            if (ready > 0)
              Expanded(
                flex: ready,
                child: Container(color: BarangStyle.readyColor),
              ),
            if (borrowed > 0)
              Expanded(
                flex: borrowed,
                child: Container(color: BarangStyle.borrowedColor),
              ),
            if (service > 0)
              Expanded(
                flex: service,
                child: Container(color: BarangStyle.serviceColor),
              ),
          ],
        ),
      ),
    );
  }

  // =========================
  // CATEGORY CARDS
  // =========================

  Widget _buildCategoryCards() {
    return Row(
      children: [
        Expanded(
          child: _CategoryCard(
            label: 'Ready',
            value: ready,
            color: BarangStyle.readyColor,
            valueColor: BarangStyle.readyText,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _CategoryCard(
            label: 'Dipinjam',
            value: borrowed,
            color: BarangStyle.borrowedColor,
            valueColor: BarangStyle.borrowedText,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _CategoryCard(
            label: 'Maintenance',
            value: service,
            color: BarangStyle.serviceColor,
            valueColor: BarangStyle.serviceText,
          ),
        ),
      ],
    );
  }
}

// =========================
// CATEGORY CARD
// =========================

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.valueColor,
  });

  final String label;
  final int value;
  final Color color;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: BarangStyle.summaryBackground,
        borderRadius: BorderRadius.circular(BarangStyle.summaryCardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: BarangStyle.categoryLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Text('$value', style: BarangStyle.categoryValue),
                const SizedBox(width: 4),
                Text(
                  'Unit',
                  style: BarangStyle.categoryUnit.copyWith(color: valueColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
