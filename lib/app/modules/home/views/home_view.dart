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

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeStyle.background,

      // =========================
      // BODY
      // =========================
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: const HomeHeader()),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // =========================
                // DASHBOARD INTRO
                // =========================
                const Text('Dashboard', style: HomeStyle.sectionTitle),

                const SizedBox(height: 6),

                const Text(
                  'Pantau inventaris peralatan kelistrikan, '
                  'peminjaman, pengembalian, dan kondisi barang.',
                  style: HomeStyle.sectionSubtitle,
                ),

                const SizedBox(height: 18),

                // =========================
                // TEMPORARY DASHBOARD CARD
                // =========================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: HomeStyle.cardDecoration,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F8F2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.analytics_rounded,
                          color: HomeStyle.primary,
                          size: 24,
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        'Dashboard Inventaris',
                        style: TextStyle(
                          color: HomeStyle.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Dashboard akan menampilkan ringkasan '
                        'inventaris, ketersediaan peralatan, '
                        'ranking peminjaman, peminjam aktif, '
                        'dan aktivitas terbaru.',
                        style: TextStyle(
                          color: HomeStyle.textSecondary,
                          fontSize: 12,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDFA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: 17,
                              color: HomeStyle.primary,
                            ),

                            SizedBox(width: 8),

                            Expanded(
                              child: Text(
                                'Tahap awal pengembangan dashboard',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: HomeStyle.primaryDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // =========================
                // NEXT SECTION PLACEHOLDER
                // =========================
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

                const RecentBorrowingActivity(),

                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),

      // =========================
      // BOTTOM NAVIGATION
      // =========================
      bottomNavigationBar: Obx(
        () => HomeBottomNavigation(
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeMenu,
        ),
      ),
    );
  }
}
