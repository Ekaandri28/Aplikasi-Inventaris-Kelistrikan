import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../../../data/models/barang/barang_model.dart';
import '../controllers/barang_controller.dart';
import '../widgets/barang_header.dart';
import '../widgets/inventory_condition_card.dart';
import '../widgets/search_and_filters.dart';
import '../widgets/item_barang_card.dart';
import '../styles/barang_style.dart';

class BarangView extends GetView<BarangController> {
  const BarangView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BarangStyle.background,

      body: SafeArea(
        bottom: false,
        child: ListView(
          controller: controller.scrollController,
          padding: EdgeInsets.zero,
          children: [
            // HEADER
            const BarangHeader(),

            // RINGKASAN KONDISI INVENTARIS
            InventoryConditionCard(
              total: controller.summary.totalUnits,
              ready: controller.summary.readyUnits,
              borrowed: controller.summary.borrowedUnits,
              service: controller.summary.maintenanceUnits,
            ),

            // SEARCH DAN FILTER
            const SearchAndFilters(),

            // DAFTAR BARANG DINAMIS
            Obx(() {
              final filteredItems = controller.filteredItems;
              final items = controller.visibleItems;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (filteredItems.isEmpty)
                    _buildEmptyState()
                  else ...[
                    ...items.map(
                      (item) => ItemBarangCard(
                        kodeBarang: item.idEquipment,
                        namaBarang: item.itemName,
                        status: item.status,
                        ruangan: item.location.roomName,
                        lemari: item.location.cabinetName,
                        rak: item.location.locationInRoom,
                        spesifikasi: item.specifications
                            .map(
                              (spec) => {
                                'label': spec.label,
                                'value': spec.value,
                              },
                            )
                            .toList(),
                        onLocationPressed: () => _openCabinetForItem(item),
                      ),
                    ),

                    if (controller.isLoadingMore.value)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Column(
                            children: [
                              SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: BarangStyle.primary,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Memuat barang berikutnya...',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ],
              );
            }),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 1,
        onTap: _changeMenu,
      ),
    );
  }

  void _openCabinetForItem(BarangItemModel item) {
    Get.toNamed(
      Routes.detailLemari,
      arguments: {
        'kodeLemari': item.location.cabinetName,
        'namaLemari': item.location.cabinetName,
        'lokasiRak': item.location.locationInRoom,
        'namaRuangan': item.location.roomName,
        'selectedNamaBarang': item.itemName,
      },
    );
  }

  // =========================================================
  // NAVIGATION
  // =========================================================

  void _changeMenu(int index) {
    final menuRoutes = [
      Routes.home,
      Routes.barang,
      Routes.scan,
      Routes.dataPeminjam,
      Routes.ruangan,
    ];

    if (index < 0 || index >= menuRoutes.length) return;

    if (index == 1) return;

    Get.offNamed(menuRoutes[index]);
  }

  // =========================================================
  // EMPTY STATE
  // =========================================================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDFA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.inventory_2_outlined,
              size: 28,
              color: BarangStyle.primary,
            ),
          ),

          const SizedBox(height: 14),

          const Text(
            'Barang tidak ditemukan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Coba gunakan kata kunci atau filter yang berbeda.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}
