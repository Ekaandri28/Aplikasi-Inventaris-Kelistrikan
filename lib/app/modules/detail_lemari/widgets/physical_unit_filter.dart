import 'package:flutter/material.dart';

import '../styles/detail_lemari_style.dart';

class PhysicalUnitFilter extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onChanged;
  final List<Map<String, dynamic>> units;

  const PhysicalUnitFilter({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
    required this.units,
  });

  static const filters = ['Semua', 'Dipinjam', 'Maintenance'];

  int _countFor(String filter) {
    if (filter == 'Semua') return units.length;

    return units.where((unit) => unit['status'] == filter).length;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;
          final count = _countFor(filter);

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => onChanged(filter),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? DetailLemariStyle.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? DetailLemariStyle.primary
                        : DetailLemariStyle.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      filter,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : DetailLemariStyle.subtitle,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.2)
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : DetailLemariStyle.subtitle,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
