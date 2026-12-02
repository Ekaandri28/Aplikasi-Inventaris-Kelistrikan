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
    var sortExpanded = false;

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
                (draftSort != 'Default' ? 1 : 0);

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
                            const SizedBox(height: 13),
                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: [
                                _buildFilterChip(
                                  label: 'Semua',
                                  value: 'Semua',
                                  selected: draftAvailability,
                                  color: RuanganStyle.primary,
                                  onTap: (value) {
                                    setModalState(() {
                                      draftAvailability = value;
                                    });
                                  },
                                ),
                                _buildFilterChip(
                                  label: 'Lengkap',
                                  value: 'Lengkap',
                                  selected: draftAvailability,
                                  color: const Color(0xFF059669),
                                  onTap: (value) {
                                    setModalState(() {
                                      draftAvailability = value;
                                    });
                                  },
                                ),
                                _buildFilterChip(
                                  label: 'Hampir Lengkap',
                                  value: 'Hampir Lengkap',
                                  selected: draftAvailability,
                                  color: const Color(0xFFD97706),
                                  onTap: (value) {
                                    setModalState(() {
                                      draftAvailability = value;
                                    });
                                  },
                                ),
                                _buildFilterChip(
                                  label: 'Ketersediaan Rendah',
                                  value: 'Ketersediaan Rendah',
                                  selected: draftAvailability,
                                  color: const Color(0xFFDC2626),
                                  onTap: (value) {
                                    setModalState(() {
                                      draftAvailability = value;
                                    });
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 27),

                            _buildSectionHeading(
                              icon: Icons.handyman_outlined,
                              title: 'Kondisi Perawatan',
                              subtitle: 'Pilih kondisi perawatan ruangan',
                            ),
                            const SizedBox(height: 13),
                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: [
                                _buildFilterChip(
                                  label: 'Semua',
                                  value: 'Semua Kondisi',
                                  selected: draftMaintenance,
                                  color: RuanganStyle.primary,
                                  onTap: (value) {
                                    setModalState(() {
                                      draftMaintenance = value;
                                    });
                                  },
                                ),
                                _buildFilterChip(
                                  label: 'Perawatan Rutin',
                                  value: 'Perawatan Rutin',
                                  selected: draftMaintenance,
                                  color: const Color(0xFFD97706),
                                  onTap: (value) {
                                    setModalState(() {
                                      draftMaintenance = value;
                                    });
                                  },
                                ),
                                _buildFilterChip(
                                  label: 'Perlu Perbaikan',
                                  value: 'Perlu Perbaikan',
                                  selected: draftMaintenance,
                                  color: const Color(0xFFDC2626),
                                  onTap: (value) {
                                    setModalState(() {
                                      draftMaintenance = value;
                                    });
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 27),

                            _buildSectionHeading(
                              icon: Icons.sort_rounded,
                              title: 'Urutkan Ruangan',
                              subtitle: 'Atur urutan daftar ruangan',
                            ),
                            const SizedBox(height: 13),

                            _buildSortAccordion(
                              selectedValue: draftSort,
                              expanded: sortExpanded,
                              onToggle: () {
                                setModalState(() {
                                  sortExpanded = !sortExpanded;
                                });
                              },
                              onSelected: (value) {
                                setModalState(() {
                                  draftSort = value;
                                  sortExpanded = false;
                                });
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
                                  sortExpanded = false;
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

  Widget _buildFilterChip({
    required String label,
    required String value,
    required String selected,
    required Color color,
    required ValueChanged<String> onTap,
  }) {
    final isSelected = selected == value;

    return InkWell(
      onTap: () => onTap(value),
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.10) : _surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? color : _border,
            width: isSelected ? 1.4 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              Icon(Icons.check_circle, size: 14, color: color),
              const SizedBox(width: 6),
            ] else ...[
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 7),
            ],
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? color : _textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortAccordion({
    required String selectedValue,
    required bool expanded,
    required VoidCallback onToggle,
    required ValueChanged<String> onSelected,
  }) {
    const options = [
      'Default',
      'Nama A–Z',
      'Nama Z–A',
      'Ketersediaan Tertinggi',
      'Ketersediaan Terendah',
      'Jumlah Alat Terbanyak',
      'Jumlah Alat Tersedikit',
    ];

    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(13),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
              child: Row(
                children: [
                  const Icon(
                    Icons.sort_rounded,
                    size: 18,
                    color: RuanganStyle.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selectedValue,
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: _textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          expanded
                              ? 'Pilih metode pengurutan'
                              : 'Ketuk untuk mengubah urutan',
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 9,
                            color: _textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 22,
                      color: _textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Column(
                children: options.map((option) {
                  final isSelected = selectedValue == option;

                  return Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: InkWell(
                      onTap: () => onSelected(option),
                      borderRadius: BorderRadius.circular(10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _selectedBackground
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF99D5CE)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: TextStyle(
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontSize: 11,
                                  fontWeight: isSelected
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                  color: isSelected
                                      ? RuanganStyle.primary
                                      : _textPrimary,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 17,
                                color: RuanganStyle.primary,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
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
                hintText: 'Cari nama ruangan, lokasi, atau PJ',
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
                (controller.selectedSort.value != 'Default' ? 1 : 0);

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
