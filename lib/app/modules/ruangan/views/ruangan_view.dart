import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';

import '../controllers/ruangan_controller.dart';
import '../styles/ruangan_style.dart';

import '../widgets/ruangan_header.dart';
import '../widgets/ruangan_search_filter.dart';
import '../widgets/ruangan_section_header.dart';
import '../widgets/ruangan_card.dart';

class RuanganView extends GetView<RuanganController> {
  const RuanganView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RuanganStyle.background,

      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // HEADER
            const RuanganHeader(),

            // SEARCH & FILTER
            const RuanganSearchFilter(),

            // SECTION TITLE
            const RuanganSectionHeader(),

            // ROOM LIST
            Obx(() {
              final roomList = controller.filteredRooms;

              if (roomList.isEmpty) {
                return _buildEmptyState();
              }

              return Column(
                children: roomList.map((room) {
                  return GestureDetector(
                    onTap: () {
                      Get.toNamed(
                        Routes.isiRuangan,
                        arguments: {
                          'namaRuangan': room.name,
                          'deskripsi': room.description,
                          'status': room.status,
                          'picNama': room.personInCharge,
                          'jumlahTersedia': room.available,
                          'jumlahTotal': room.total,
                        },
                      );
                    },
                    child: RuanganCard(room: room),
                  );
                }).toList(),
              );
            }),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 4,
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

    // Tidak berpindah jika Ruangan sedang aktif.
    if (index == 4) return;

    Get.offNamed(menuRoutes[index]);
  }

  // =========================
  // EMPTY STATE
  // =========================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 36,
      ),
      decoration: RuanganStyle.cardDecoration,
      child: const Column(
        children: [
          Icon(
            Icons.meeting_room_outlined,
            size: 42,
            color: RuanganStyle.subtitle,
          ),
          SizedBox(height: 12),
          Text(
            'Ruangan tidak ditemukan',
            style: TextStyle(
              color: RuanganStyle.title,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Coba gunakan kata kunci atau filter lainnya.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: RuanganStyle.subtitle,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}