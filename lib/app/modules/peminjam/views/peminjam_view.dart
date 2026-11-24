import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/widgets/bottom_navigation.dart';
import '../controllers/peminjam_controller.dart';
import '../styles/peminjam_style.dart';
import '../widgets/peminjam_card.dart';
import '../widgets/peminjam_header.dart';
import '../widgets/search_filter_section.dart';

class PeminjamView extends GetView<PeminjamController> {
  const PeminjamView({super.key});

  void _changeMenu(int index) {
    const routes = [
      '/home',
      '/barang',
      '/scan',
      '/data-peminjam',
      '/ruangan',
    ];

    if (index < 0 || index >= routes.length || index == 3) {
      return;
    }

    Get.offNamed(routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PeminjamStyle.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const PeminjamHeader(),
            const SearchFilterSection(),
            Expanded(
              child: Obx(() {
                final data = controller.filteredPeminjam;

                if (data.isEmpty) {
                  return const Center(
                    child: Text(
                      'Data peminjam tidak ditemukan.',
                      style: TextStyle(
                        fontSize: 13,
                        color: PeminjamStyle.textSecondary,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return PeminjamCard(
                      peminjam: data[index],
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 3,
        onTap: _changeMenu,
      ),
    );
  }
}