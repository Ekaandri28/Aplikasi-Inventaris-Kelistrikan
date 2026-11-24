import 'package:flutter/material.dart';

import '../styles/barang_style.dart';

class SearchAndFilters extends StatelessWidget {
  const SearchAndFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: BarangStyle.searchSectionPadding,
      child: Column(
        children: [
          _buildSearchField(),
          const SizedBox(height: BarangStyle.searchFilterSpacing),
          _buildRoomFilter(),
        ],
      ),
    );
  }

  // =========================
  // SEARCH FIELD
  // =========================

  Widget _buildSearchField() {
    return Container(
      width: double.infinity,
      height: 44,
      decoration: BarangStyle.searchFieldDecoration,
      child: Stack(
        children: [
          Container(decoration: BarangStyle.searchBorderDecoration),
          Row(
            children: [
              const SizedBox(width: 14),
              const Icon(
                Icons.search,
                size: 18,
                color: BarangStyle.searchHintColor,
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Cari alat, SKU, merk, lokasi rak...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: BarangStyle.searchHint,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  padding: BarangStyle.filterButtonPadding,
                  decoration: BarangStyle.filterButtonDecoration,
                  child: const Icon(
                    Icons.tune,
                    size: 16,
                    color: BarangStyle.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================
  // ROOM FILTER
  // =========================

  Widget _buildRoomFilter() {
    return Container(
      width: double.infinity,
      padding: BarangStyle.roomFilterPadding,
      decoration: BarangStyle.roomFilterDecoration,
      child: Row(
        children: [
          const Icon(
            Icons.location_on_outlined,
            size: 16,
            color: BarangStyle.roomLabelColor,
          ),
          const SizedBox(width: 8),
          const Text('Ruangan Lab:', style: BarangStyle.roomLabel),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Seluruh Area Kelistrikan',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: BarangStyle.roomValue,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: BarangStyle.roomLabelColor,
          ),
        ],
      ),
    );
  }
}
