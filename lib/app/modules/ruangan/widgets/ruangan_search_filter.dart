import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ruangan_controller.dart';
import '../styles/ruangan_style.dart';

class RuanganSearchFilter extends GetView<RuanganController> {
  const RuanganSearchFilter({super.key});

  static const Color _textPrimary = Color(0xFF1E293B);
  static const Color _textSecondary = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _surface = Color(0xFFF8FAFC);
  static const Color _selectedBackground = Color(0xFFE0F2F1);

  void _showFilter(BuildContext context) {
    var draftAvailability = controller.selectedAvailability.value;
    var draftMaintenance = controller.selectedMaintenance.value;
    var draftSort = controller.selectedSort.value;
    var draftItemType = controller.selectedItemType.value;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final activeCount =
                (draftAvailability != 'Semua' ? 1 : 0) +
                (draftMaintenance != 'Semua Kondisi' ? 1 : 0) +
                (draftSort != 'Default' ? 1 : 0) +
                (draftItemType != 'Semua Jenis Barang' ? 1 : 0);

            return Container(
              height: MediaQuery.of(context).size.height * 0.78,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // HEADER
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 16, 16),
                      child: Column(
                        children: [
                          Container(
                            width: 38,
                            height: 4,
                            decoration: BoxDecoration(
                              color: _border,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: _selectedBackground,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: const Icon(
                                  Icons.tune_rounded,
                                  color: RuanganStyle.primary,
                                  size: 21,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Filter Ruangan',
                                      style: TextStyle(
                                        fontFamily: 'Plus Jakarta Sans',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: _textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      activeCount == 0
                                          ? 'Tampilkan semua ruangan'
                                          : '$activeCount filter sedang dipilih',
                                      style: const TextStyle(
                                        fontFamily: 'Plus Jakarta Sans',
                                        fontSize: 11,
                                        color: _textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.pop(sheetContext),
                                icon: const Icon(
                                  Icons.close_rounded,
                                  color: _textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1, color: _border),

                    // FILTER CONTENT
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeading(
                              icon: Icons.inventory_2_outlined,
                              title: 'Ketersediaan Alat',
                              subtitle: 'Pilih berdasarkan ketersediaan alat di ruangan',
                            ),
                            const SizedBox(height: 12),
                            _buildDropdown(
                              value: draftAvailability,
                              options: controller
                                  .filterConfig
                                  .availability
                                  .options
                                  .map((option) => option.label)
                                  .toList(),
                              onChanged: (value) {
                                setModalState(() => draftAvailability = value);
                              },
                            ),

                            const SizedBox(height: 24),

                            _buildSectionHeading(
                              icon: Icons.handyman_outlined,
                              title: 'Status Barang',
                              subtitle: 'Pilih berdasarkan status unit alat',
                            ),
                            const SizedBox(height: 12),
                            _buildDropdown(
                              value: draftMaintenance,
                              options: controller.filterConfig.condition.options
                                  .map((option) => option.label)
                                  .toList(),
                              onChanged: (value) {
                                setModalState(() => draftMaintenance = value);
                              },
                            ),

                            const SizedBox(height: 24),

                            _buildSectionHeading(
                              icon: Icons.category_outlined,
                              title: 'Jenis Barang',
                              subtitle:
                                  'Pilih nama barang yang tersedia di ruangan',
                            ),
                            const SizedBox(height: 12),
                            _buildDropdown(
                              value: draftItemType,
                              options: controller.itemTypeOptions,
                              onChanged: (value) {
                                setModalState(() => draftItemType = value);
                              },
                            ),

                            const SizedBox(height: 24),

                            _buildSectionHeading(
                              icon: Icons.sort_rounded,
                              title: 'Urutkan Ruangan',
                              subtitle: 'Atur urutan daftar ruangan',
                            ),
                            const SizedBox(height: 12),
                            _buildDropdown(
                              value: draftSort,
                              options: controller.filterConfig.sort.options
                                  .map((option) => option.label)
                                  .toList(),
                              onChanged: (value) {
                                setModalState(() => draftSort = value);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    // FOOTER
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(top: BorderSide(color: _border)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setModalState(() {
                                  draftAvailability = 'Semua';
                                  draftMaintenance = 'Semua Kondisi';
                                  draftSort = 'Default';
                                  draftItemType = 'Semua Jenis Barang';
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _textSecondary,
                                side: const BorderSide(color: _border),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Reset',
                                style: TextStyle(
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.applyFilters(
                                  availability: draftAvailability,
                                  maintenance: draftMaintenance,
                                  sort: draftSort,
                                  itemType: draftItemType,
                                );
                                Navigator.pop(sheetContext);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: RuanganStyle.primary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Terapkan Filter',
                                style: TextStyle(
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionHeading({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: RuanganStyle.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: _textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 10,
                  color: _textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    final safeValue = options.contains(value) ? value : options.first;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safeValue,
          isExpanded: true,
          borderRadius: BorderRadius.circular(12),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: RuanganStyle.primary,
            size: 23,
          ),
          style: const TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: _textPrimary,
          ),
          items: options.map((option) {
            final selected = option == safeValue;

            return DropdownMenuItem<String>(
              value: option,
              child: Row(
                children: [
                  Expanded(
                    child: Text(option, overflow: TextOverflow.ellipsis),
                  ),
                  if (selected)
                    const Icon(
                      Icons.check_rounded,
                      color: RuanganStyle.primary,
                      size: 18,
                    ),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: RuanganStyle.searchDecoration,
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            size: 20,
            color: RuanganStyle.textMuted,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchRooms,
              style: RuanganStyle.searchInput,
              decoration: const InputDecoration(
                hintText: 'Cari ruangan, barang, kode alat, lemari, atau PJ',
                hintStyle: RuanganStyle.searchHint,
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 11),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 1, height: 25, color: RuanganStyle.border),
          const SizedBox(width: 10),
          Obx(() {
            final activeCount =
                (controller.selectedAvailability.value != 'Semua' ? 1 : 0) +
                (controller.selectedMaintenance.value != 'Semua Kondisi'
                    ? 1
                    : 0) +
                (controller.selectedSort.value != 'Default' ? 1 : 0) +
                (controller.selectedItemType.value != 'Semua Jenis Barang'
                    ? 1
                    : 0);

            return InkWell(
              onTap: () => _showFilter(context),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: activeCount > 0 ? _selectedBackground : _surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: activeCount > 0 ? const Color(0xFF99D5CE) : _border,
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 19,
                      color: activeCount > 0
                          ? RuanganStyle.primary
                          : _textSecondary,
                    ),
                    if (activeCount > 0)
                      Positioned(
                        top: -13,
                        right: -13,
                        child: Container(
                          width: 17,
                          height: 17,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: RuanganStyle.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$activeCount',
                            style: const TextStyle(
                              fontFamily: 'Plus Jakarta Sans',
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
