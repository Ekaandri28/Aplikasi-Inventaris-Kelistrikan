import '../models/home/active_borrower_model.dart';
import '../models/home/inventory_summary_model.dart';
import '../models/home/popular_item_model.dart';
import '../models/home/recent_activity_model.dart';
import '../providers/dummy/home_data_dummy.dart';

class HomeRepository {
  InventorySummaryModel getInventorySummary() {
    return HomeMockProvider.inventorySummary;
  }

  List<PopularItemModel> getPopularItems(String period) {
    switch (period) {
      case 'Harian':
        return HomeMockProvider.dailyPopularItems;
      case 'Bulanan':
        return HomeMockProvider.monthlyPopularItems;
      case 'Mingguan':
      default:
        return HomeMockProvider.weeklyPopularItems;
    }
  }

  List<ActiveBorrowerModel> getActiveBorrowers() {
    return HomeMockProvider.activeBorrowers;
  }

  List<RecentActivityModel> getRecentActivities() {
    return HomeMockProvider.recentActivities;
  }
}
