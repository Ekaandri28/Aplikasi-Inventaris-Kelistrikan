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

      // =========================
      // BODY
      // =========================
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

            // DAFTAR BARANG
            _buildSectionTitle(),

            // ITEM 1 - READY
            const ItemBarangCard(
              kodeBarang: 'FLK-87V-001',
              namaBarang: 'Fluke 87V Industrial Multimeter',
              status: 'READY',
              ruangan: 'Lab Elektronika Dasar',
              lemari: 'Lemari A1',
              rak: 'Rak 1 (Atas)',
            ),

            // ITEM 2 - DIPINJAM
            const ItemBarangCard(
              kodeBarang: 'KYO-2002-002',
              namaBarang: 'Kyoritsu Clamp Meter',
              status: 'DIPINJAM',
              ruangan: 'Lab Pengukuran',
              lemari: 'Lemari 01 CAB-LAB1-01',
              rak: 'Rak 2 Tengah',
            ),

            // ITEM 3 - DIPINJAM
            const ItemBarangCard(
              kodeBarang: 'MGR-MIT-008',
              namaBarang: 'Megger MIT420/2 Tester',
              status: 'DIPINJAM',
            ),

            // ITEM 4 - MAINTENANCE
            const ItemBarangCard(
              kodeBarang: 'FLK-1AC-004',
              namaBarang: 'Voltage Tester Fluke 1AC-II',
              status: 'MAINTENANCE',
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // =========================
      // BOTTOM NAVIGATION
      // =========================
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 1,
        onTap: _changeMenu,
      ),
    );
  }

  // =========================
  // NAVIGATION
  // =========================
  void _changeMenu(int index) {
    final menuRoutes = [
      Routes.home,
      Routes.barang,
      Routes.scan,
      Routes.dataPeminjam,
      Routes.ruangan,
    ];

    if (index < 0 || index >= menuRoutes.length) return;

    // Jika menekan tab Barang yang sedang aktif,
    // tidak perlu berpindah halaman.
    if (index == 1) return;

    Get.offNamed(menuRoutes[index]);
  }

  // =========================
  // SECTION TITLE
  // =========================
  Widget _buildSectionTitle() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Daftar Barang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E293B),
            ),
          ),
          Text(
            '4 Barang',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}