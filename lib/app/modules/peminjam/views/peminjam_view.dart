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
    const routes = ['/home', '/barang', '/scan', '/data-peminjam', '/ruangan'];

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
                final filteredData = controller.filteredPeminjam;
                final data = controller.visiblePeminjam;

                if (filteredData.isEmpty) {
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
                  controller: controller.scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount:
                      data.length + (controller.isLoadingMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= data.length) {
                      return const _PeminjamLoadingIndicator();
                    }

                    return PeminjamCard(peminjam: data[index]);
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

class _PeminjamLoadingIndicator extends StatelessWidget {
  const _PeminjamLoadingIndicator();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Column(
          children: [
            SizedBox(
              width: 25,
              height: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Color(0xFF0D9488),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Memuat data peminjam berikutnya...',
              style: TextStyle(
                fontSize: 11,
                color: PeminjamStyle.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
