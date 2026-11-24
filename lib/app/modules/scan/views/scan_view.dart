import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/scan_controller.dart';
import '../styles/scan_style.dart';
import '../widgets/scan_action_card.dart';
import '../widgets/scan_header.dart';
import '../widgets/scan_information_card.dart';

class ScanView extends GetView<ScanController> {
  const ScanView({super.key});

  void _changeMenu(int index) {
    switch (index) {
      case 0:
        Get.offNamed(Routes.home);
        break;
      case 1:
        Get.offNamed(Routes.barang);
        break;
      case 2:
        break;
      case 3:
        Get.offNamed(Routes.dataPeminjam);
        break;
      case 4:
        Get.offNamed(Routes.ruangan);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScanStyle.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 60,
              decoration: const BoxDecoration(
                color: ScanStyle.primary,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: const Center(
                child: Text(
                  'Scan Barang',
                  style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: ScanStyle.white,
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ScanHeader(),
                    const SizedBox(height: 24),
                    ScanActionCard(onScan: controller.openScanner),
                    const SizedBox(height: 24),
                    const ScanInformationCard(),
                    const SizedBox(height: 20),
                    _buildGuideButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 2,
        onTap: _changeMenu,
      ),
    );
  }

  Widget _buildGuideButton() {
    return InkWell(
      onTap: controller.showScanGuide,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: ScanStyle.cardDecoration,
        child: const Row(
          children: [
            Icon(Icons.menu_book_rounded, color: ScanStyle.primary, size: 22),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Lihat Panduan Scan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: ScanStyle.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: ScanStyle.textMuted,
              size: 15,
            ),
          ],
        ),
      ),
    );
  }
}
