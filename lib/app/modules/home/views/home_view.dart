import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../styles/home_style.dart';
import '../widgets/home_header.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/inventory_summary.dart';
import '../widgets/inventory_chart.dart';
import '../widgets/popular_items.dart';
import '../widgets/active_borrowers.dart';
import '../widgets/recent_borrowing_activity.dart';
import '../../../routes/app_pages.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeStyle.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // HEADER: PROFIL DAN SELAMAT DATANG
          const SliverToBoxAdapter(child: HomeHeader()),

          // RINGKASAN INVENTARIS
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text(
                  'Ringkasan Inventaris',
                  style: HomeStyle.sectionTitle,
                ),

                const SizedBox(height: 6),

                const Text(
                  'Informasi status dan jumlah peralatan.',
                  style: HomeStyle.sectionSubtitle,
                ),

                const SizedBox(height: 12),

                const InventorySummary(),

                const SizedBox(height: 12),

                const InventoryChart(),

                const SizedBox(height: 12),

                const PopularItems(),

                const SizedBox(height: 12),

                const ActiveBorrowers(),

                const SizedBox(height: 12),

                RecentBorrowingActivity(
                  onViewAll: () {
                    Get.toNamed(Routes.dataPeminjam);
                  },
                ),

                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Obx(
        () => HomeBottomNavigation(
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeMenu,
        ),
      ),
    );
  }
}
