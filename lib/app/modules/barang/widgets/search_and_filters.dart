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

  Color _statusColor(String status) {
    switch (status) {
      case 'Ready':
        return const Color(0xFF059669);
      case 'Dipinjam':
        return const Color(0xFFD97706);
      case 'Maintenance':
        return const Color(0xFFDC2626);
      default:
        return BarangStyle.primary;
    }
  }

  void _showFilter(BuildContext context) {
    var temporaryStatus = controller.selectedStatus.value;
    var temporaryRoom = controller.selectedRoom.value;
    var temporaryCabinet = controller.selectedCabinet.value;
    var temporaryBrand = controller.selectedBrand.value;
    var temporaryItemName = controller.selectedItemName.value;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final activeCount = [
              temporaryStatus != controller.allStatusLabel,
              temporaryRoom != controller.allRoomLabel,
              temporaryCabinet != controller.allCabinetLabel,
              temporaryBrand != controller.allBrandLabel,
              temporaryItemName != controller.allItemNameLabel,
            ].where((active) => active).length;

            return Container(
              height: MediaQuery.of(context).size.height * 0.78,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
              ),
              child: SafeArea(
                child: Column(
                  children: [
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
                                          ? 'Persempit daftar inventaris'
                                          : '$activeCount filter tambahan dipilih',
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
                                icon: const Icon(Icons.close_rounded),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, color: _border),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildStatusFilter(
                              selected: temporaryStatus,
                              onChanged: (value) {
                                setModalState(() => temporaryStatus = value);
                              },
                            ),
                            const SizedBox(height: 22),
                            _buildDropdown(
                              title: 'Ruangan',
                              subtitle: 'Lokasi laboratorium penyimpanan',
                              icon: Icons.location_on_outlined,
                              value: temporaryRoom,
                              options: controller.roomFilters,
                              onChanged: (value) {
                                setModalState(() => temporaryRoom = value);
                              },
                            ),
                            const SizedBox(height: 20),
                            _buildDropdown(
                              title: 'Lemari',
                              subtitle: 'Lokasi lemari penyimpanan',
                              icon: Icons.inventory_2_outlined,
                              value: temporaryCabinet,
                              options: controller.cabinetFilters,
                              onChanged: (value) {
                                setModalState(() => temporaryCabinet = value);
                              },
                            ),
                            const SizedBox(height: 20),
                            _buildDropdown(
                              title: 'Merek',
                              subtitle: 'Pilih produsen peralatan',
                              icon: Icons.business_outlined,
                              value: temporaryBrand,
                              options: controller.brandFilters,
                              onChanged: (value) {
                                setModalState(() => temporaryBrand = value);
                              },
                            ),
                            const SizedBox(height: 20),
                            _buildDropdown(
                              title: 'Jenis / Nama Alat',
                              subtitle: 'Pilih kelompok peralatan',
                              icon: Icons.category_outlined,
                              value: temporaryItemName,
                              options: controller.itemNameFilters,
                              onChanged: (value) {
                                setModalState(() => temporaryItemName = value);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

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
                                  temporaryStatus = controller.allStatusLabel;
                                  temporaryRoom = controller.allRoomLabel;
                                  temporaryCabinet = controller.allCabinetLabel;
                                  temporaryBrand = controller.allBrandLabel;
                                  temporaryItemName =
                                      controller.allItemNameLabel;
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
                                controller.changeStatusFilter(temporaryStatus);
                                controller.applyAdvancedFilters(
                                  room: temporaryRoom,
                                  cabinet: temporaryCabinet,
                                  brand: temporaryBrand,
                                  itemName: temporaryItemName,
                                );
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
                                'Tampilkan Hasil',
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

  Widget _buildDropdown({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    final safeValue = options.contains(value) ? value : options.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: safeValue,
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: _surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: BarangStyle.primary,
                width: 1.4,
              ),
            ),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: _textSecondary,
          ),
          style: const TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          items: options.map((option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
        ),
      ],
    );
  }

  Widget _buildStatusChip({
    required String label,
    required String value,
    required String selected,
    required ValueChanged<String> onTap,
  }) {
    final isSelected = selected == value;
    final color = _statusColor(value);

    return InkWell(
      onTap: () => onTap(value),
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.10) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? color : _border,
            width: isSelected ? 1.3 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              Icon(Icons.check_circle, size: 13, color: color),
              const SizedBox(width: 5),
            ] else ...[
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? color : _textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilter({
    required String selected,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.tune_rounded,
              size: 18,
              color: BarangStyle.primary,
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Barang',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: _textPrimary,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Pilih kondisi atau status peminjaman alat',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 10,
                      color: _textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: controller.statusFilters.map((option) {
            return _buildStatusChip(
              label: option['label']!,
              value: option['value']!,
              selected: selected,
              onTap: onChanged,
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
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
                      hintText: 'Cari nama, kode, merek, atau lokasi alat',
                      hintStyle: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 10,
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
                  final activeCount = controller.activeFilterCount;

                  return InkWell(
                    onTap: () => _showFilter(context),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: activeCount > 0
                            ? const Color(0xFFE0F2F1)
                            : _surface,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: activeCount > 0
                              ? const Color(0xFF99D5CE)
                              : _border,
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
          ),
        ],
      ),
    );
  }
}
