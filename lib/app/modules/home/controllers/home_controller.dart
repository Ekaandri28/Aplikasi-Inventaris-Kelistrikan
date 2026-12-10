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
    inventorySummary.value = repository.getInventorySummary();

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

  // ==========================================
  // RESET DUMMY DATA
  // ==========================================

  void resetDemoData() {
    loadDashboard();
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
