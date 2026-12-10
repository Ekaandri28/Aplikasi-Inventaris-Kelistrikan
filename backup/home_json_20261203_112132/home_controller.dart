import 'package:get/get.dart';

import '../../../data/models/home/active_borrower_model.dart';
import '../../../data/models/home/inventory_summary_model.dart';
import '../../../data/models/home/popular_item_model.dart';
import '../../../data/models/home/recent_activity_model.dart';
import '../../../data/repositories/home_repository.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  HomeController({required this.repository});

  final HomeRepository repository;

  // Nilai awal untuk mengembalikan mock data.
  late final InventorySummaryModel initialSummary = repository
      .getInventorySummary();

  // ==========================================
  // NAVIGASI
  // ==========================================

  final selectedIndex = 0.obs;

  final List<String> menuRoutes = [
    Routes.home,
    Routes.barang,
    Routes.scan,
    Routes.dataPeminjam,
    Routes.ruangan,
  ];

  // ==========================================
  // DASHBOARD STATE
  // ==========================================

  final Rxn<InventorySummaryModel> inventorySummary =
      Rxn<InventorySummaryModel>();

  final RxList<PopularItemModel> popularItems = <PopularItemModel>[].obs;

  final RxList<ActiveBorrowerModel> activeBorrowers =
      <ActiveBorrowerModel>[].obs;

  final RxList<RecentActivityModel> recentActivities =
      <RecentActivityModel>[].obs;

  final RxString selectedPeriod = 'Mingguan'.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  // ==========================================
  // LOAD DASHBOARD
  // ==========================================

  void loadDashboard() {
    inventorySummary.value = initialSummary;

    activeBorrowers.assignAll(repository.getActiveBorrowers());

    recentActivities.assignAll(repository.getRecentActivities());

    changePeriod('Mingguan');
  }

  // ==========================================
  // POPULAR ITEMS
  // ==========================================

  void changePeriod(String period) {
    const availablePeriods = ['Harian', 'Mingguan', 'Bulanan'];

    if (!availablePeriods.contains(period)) return;

    selectedPeriod.value = period;

    popularItems.assignAll(repository.getPopularItems(period));
  }

  void updatePopularItem({
    required String itemCode,
    int? borrowCount,
    double? percentage,
  }) {
    final index = popularItems.indexWhere((item) => item.itemCode == itemCode);

    if (index == -1) return;

    final current = popularItems[index];

    popularItems[index] = current.copyWith(
      borrowCount: borrowCount ?? current.borrowCount,
      percentage: percentage ?? current.percentage,
    );
  }

  // ==========================================
  // INVENTORY SUMMARY
  // ==========================================

  bool updateUnitCounts({required int ready, required int maintenance}) {
    if (ready < 0 || maintenance < 0) {
      return false;
    }

    final current = inventorySummary.value;

    if (current == null) return false;

    final total = ready + maintenance;

    final readyPercentage = total == 0 ? 0.0 : ready / total * 100;

    final maintenancePercentage = total == 0 ? 0.0 : maintenance / total * 100;

    inventorySummary.value = current.copyWith(
      totalUnits: total,
      readyUnits: ready,
      maintenanceUnits: maintenance,
      readyPercentage: readyPercentage,
      maintenancePercentage: maintenancePercentage,
    );

    return true;
  }

  void updateLoanMetrics({
    int? totalBorrowers,
    int? activeLoans,
    int? returnedLoans,
    int? overdueLoans,
    double? goodConditionPercentage,
    double? punctualityPercentage,
  }) {
    final current = inventorySummary.value;

    if (current == null) return;

    inventorySummary.value = current.copyWith(
      totalBorrowers: totalBorrowers ?? current.totalBorrowers,
      activeLoans: activeLoans ?? current.activeLoans,
      returnedLoans: returnedLoans ?? current.returnedLoans,
      overdueLoans: overdueLoans ?? current.overdueLoans,
      goodConditionPercentage:
          goodConditionPercentage ?? current.goodConditionPercentage,
      punctualityPercentage:
          punctualityPercentage ?? current.punctualityPercentage,
    );
  }

  // ==========================================
  // RESET MOCK DATA
  // ==========================================

  void resetDemoData() {
    inventorySummary.value = initialSummary;

    activeBorrowers.assignAll(repository.getActiveBorrowers());

    recentActivities.assignAll(repository.getRecentActivities());

    changePeriod('Mingguan');
  }

  // ==========================================
  // NAVIGATION ACTIONS
  // ==========================================

  void changeMenu(int index) {
    if (index < 0 || index >= menuRoutes.length) return;

    if (selectedIndex.value == index) return;

    selectedIndex.value = index;

    if (index == 2) {
      Get.toNamed(Routes.scan);
      return;
    }

    Get.offNamed(menuRoutes[index]);
  }

  void openProfil() {
    Get.toNamed(Routes.profil);
  }
}
