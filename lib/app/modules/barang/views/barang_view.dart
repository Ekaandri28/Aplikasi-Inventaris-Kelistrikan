import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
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
          padding: EdgeInsets.zero,
          children: [
            // HEADER
            const BarangHeader(),

            // RINGKASAN KONDISI INVENTARIS
            const InventoryConditionCard(
              total: 48,
              ready: 38,
              borrowed: 7,
              service: 3,
            ),

            // SEARCH DAN FILTER
            const SearchAndFilters(),

            // DAFTAR BARANG DINAMIS
            Obx(() {
              final items = controller.filteredItems;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (items.isEmpty)
                    _buildEmptyState()
                  else
                    ...items.map(
                      (item) => ItemBarangCard(
                        kodeBarang: item.kodeBarang,
                        namaBarang: item.namaBarang,
                        status: item.status,
                        ruangan: item.ruangan,
                        lemari: item.lemari,
                        rak: item.rak,
                        spesifikasi: item.spesifikasi,
                        namaPeminjam: item.namaPeminjam,
                        jabatanPeminjam: item.jabatanPeminjam,
                        inisialPeminjam: item.inisialPeminjam,
                        batasPengembalian: item.batasPengembalian,
                        onLocationPressed: () => _openCabinetForItem(item),
                      ),
                    ),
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

  void _openCabinetForItem(dynamic item) {
    Get.toNamed(
      Routes.detailLemari,
      arguments: {
        'kodeLemari': item.lemari ?? '-',
        'namaLemari': item.lemari ?? 'Lemari',
        'lokasiRak': item.rak ?? '-',
        'namaRuangan': item.ruangan ?? '-',
        'selectedNamaBarang': item.namaBarang,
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
