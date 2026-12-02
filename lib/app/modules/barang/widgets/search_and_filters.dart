import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/barang_controller.dart';
import '../styles/barang_style.dart';

class SearchAndFilters extends GetView<BarangController> {
  const SearchAndFilters({super.key});

  static const Color _textPrimary = Color(0xFF1E293B);
  static const Color _textSecondary = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _surface = Color(0xFFF8FAFC);

  // =========================================================
  // FILTER BOTTOM SHEET
  // =========================================================

  void _showFilter(BuildContext context) {
    var temporaryRoom = controller.selectedRoom.value;
    var temporaryStatus = controller.selectedStatus.value;
    var roomExpanded = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final activeCount =
                (temporaryRoom != 'Semua Ruangan' ? 1 : 0) +
                (temporaryStatus != 'Semua Status' ? 1 : 0);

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
                                  color: const Color(0xFFE0F2F1),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: const Icon(
                                  Icons.tune_rounded,
                                  color: BarangStyle.primary,
                                  size: 21,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Filter Barang',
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
                                          ? 'Tampilkan semua barang'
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
                                onPressed: () => Navigator.pop(context),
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
                              title: 'Status Barang',
                              subtitle:
                                  'Pilih kondisi barang yang ingin dilihat',
                            ),
                            const SizedBox(height: 13),

                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: [
                                _buildStatusChip(
                                  label: 'Semua',
                                  value: 'Semua Status',
                                  selected: temporaryStatus,
                                  color: BarangStyle.primary,
                                  onTap: (value) {
                                    setModalState(() {
                                      temporaryStatus = value;
                                    });
                                  },
                                ),
                                _buildStatusChip(
                                  label: 'Ready',
                                  value: 'READY',
                                  selected: temporaryStatus,
                                  color: const Color(0xFF059669),
                                  onTap: (value) {
                                    setModalState(() {
                                      temporaryStatus = value;
                                    });
                                  },
                                ),
                                _buildStatusChip(
                                  label: 'Dipinjam',
                                  value: 'DIPINJAM',
                                  selected: temporaryStatus,
                                  color: const Color(0xFFD97706),
                                  onTap: (value) {
                                    setModalState(() {
                                      temporaryStatus = value;
                                    });
                                  },
                                ),
                                _buildStatusChip(
                                  label: 'Maintenance',
                                  value: 'MAINTENANCE',
                                  selected: temporaryStatus,
                                  color: const Color(0xFFDC2626),
                                  onTap: (value) {
                                    setModalState(() {
                                      temporaryStatus = value;
                                    });
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 27),

                            _buildSectionHeading(
                              icon: Icons.location_on_outlined,
                              title: 'Ruangan',
                              subtitle: 'Pilih lokasi laboratorium barang',
                            ),
                            const SizedBox(height: 13),

                            Container(
                              decoration: BoxDecoration(
                                color: _surface,
                                borderRadius: BorderRadius.circular(13),
                                border: Border.all(color: _border),
                              ),
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      setModalState(() {
                                        roomExpanded = !roomExpanded;
                                      });
                                    },
                                    borderRadius: BorderRadius.circular(13),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 13,
                                        vertical: 14,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.location_on_outlined,
                                            size: 18,
                                            color: BarangStyle.primary,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  temporaryRoom,
                                                  style: const TextStyle(
                                                    fontFamily:
                                                        'Plus Jakarta Sans',
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w800,
                                                    color: _textPrimary,
                                                  ),
                                                ),
                                                const SizedBox(height: 3),
                                                Text(
                                                  roomExpanded
                                                      ? 'Pilih salah satu ruangan'
                                                      : 'Ketuk untuk melihat daftar ruangan',
                                                  style: const TextStyle(
                                                    fontFamily:
                                                        'Plus Jakarta Sans',
                                                    fontSize: 9,
                                                    color: _textSecondary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          AnimatedRotation(
                                            turns: roomExpanded ? 0.5 : 0,
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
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
                                    firstChild: const SizedBox(
                                      width: double.infinity,
                                    ),
                                    secondChild: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        10,
                                        0,
                                        10,
                                        10,
                                      ),
                                      child: Column(
                                        children: controller.roomFilters.map((
                                          room,
                                        ) {
                                          final selected =
                                              temporaryRoom == room;

                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 5,
                                            ),
                                            child: _buildRoomChip(
                                              label: room,
                                              selected: selected,
                                              onTap: () {
                                                setModalState(() {
                                                  temporaryRoom = room;
                                                  roomExpanded = false;
                                                });
                                              },
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                    crossFadeState: roomExpanded
                                        ? CrossFadeState.showSecond
                                        : CrossFadeState.showFirst,
                                    duration: const Duration(milliseconds: 200),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // FOOTER BUTTONS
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
                                  temporaryRoom = 'Semua Ruangan';
                                  temporaryStatus = 'Semua Status';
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
                                controller.changeRoomFilter(temporaryRoom);
                                controller.changeStatusFilter(temporaryStatus);
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: BarangStyle.primary,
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

  // =========================================================
  // SECTION HEADING
  // =========================================================

  Widget _buildSectionHeading({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: BarangStyle.primary),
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

  // =========================================================
  // STATUS CHIP
  // =========================================================

  Widget _buildStatusChip({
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

  // =========================================================
  // ROOM CHIP
  // =========================================================

  Widget _buildRoomChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE0F2F1) : _surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? BarangStyle.primary : _border,
            width: selected ? 1.3 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 16,
              color: selected ? BarangStyle.primary : _textSecondary,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? BarangStyle.primary : _textPrimary,
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                size: 17,
                color: BarangStyle.primary,
              ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // SEARCH FIELD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            size: 20,
            color: BarangStyle.searchHintColor,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchBarang,
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 12,
                color: _textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Cari alat, kode barang, merek, atau lokasi',
                hintStyle: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 11,
                  color: BarangStyle.searchHintColor,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 11),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 1, height: 25, color: _border),
          const SizedBox(width: 10),

          Obx(() {
            final activeCount =
                (controller.selectedRoom.value != 'Semua Ruangan' ? 1 : 0) +
                (controller.selectedStatus.value != 'Semua Status' ? 1 : 0);

            return InkWell(
              onTap: () => _showFilter(context),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: activeCount > 0 ? const Color(0xFFE0F2F1) : _surface,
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
                          ? BarangStyle.primary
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
                            color: BarangStyle.primary,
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
