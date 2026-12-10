import '../../models/home/active_borrower_model.dart';
import '../../models/home/inventory_summary_model.dart';
import '../../models/home/popular_item_model.dart';
import '../../models/home/recent_activity_model.dart';

class HomeMockProvider {
  static InventorySummaryModel get inventorySummary =>
      const InventorySummaryModel(
        totalUnits: 12,
        readyUnits: 10,
        maintenanceUnits: 2,
        readyPercentage: 83.3,
        maintenancePercentage: 16.7,
        totalBorrowers: 82,
        activeLoans: 30,
        returnedLoans: 18,
        overdueLoans: 1,
        goodConditionPercentage: 500,
        punctualityPercentage: 50,
      );

  static List<PopularItemModel> get dailyPopularItems => [
    const PopularItemModel(
      itemCode: 'SAN-CD800A',
      itemName: 'Multimeter Digital Sanwa CD800a',
      brand: 'Sanwa',
      model: 'CD800a',
      borrowCount: 8,
      percentage: 92,
    ),
    const PopularItemModel(
      itemCode: 'KYR-2002PA',
      itemName: 'Tang Ampere Kyoritsu 2002PA',
      brand: 'Kyoritsu',
      model: '2002PA',
      borrowCount: 6,
      percentage: 75,
    ),
    const PopularItemModel(
      itemCode: 'MEG-MIT420',
      itemName: 'Earth Resistance Tester Megger',
      brand: 'Megger',
      model: 'MIT420',
      borrowCount: 4,
      percentage: 58,
    ),
    const PopularItemModel(
      itemCode: 'RIG-OSC',
      itemName: 'Osiloskop Digital Rigol',
      brand: 'Rigol',
      model: 'Digital Oscilloscope',
      borrowCount: 3,
      percentage: 40,
    ),
  ];

  static List<PopularItemModel> get weeklyPopularItems => [
    const PopularItemModel(
      itemCode: 'SAN-CD800A',
      itemName: 'Multimeter Digital Sanwa CD800a',
      brand: 'Sanwa',
      model: 'CD800a',
      borrowCount: 28,
      percentage: 92,
    ),
    const PopularItemModel(
      itemCode: 'KYR-2002PA',
      itemName: 'Tang Ampere Kyoritsu 2002PA',
      brand: 'Kyoritsu',
      model: '2002PA',
      borrowCount: 21,
      percentage: 75,
    ),
    const PopularItemModel(
      itemCode: 'MEG-MIT420',
      itemName: 'Earth Resistance Tester Megger',
      brand: 'Megger',
      model: 'MIT420',
      borrowCount: 16,
      percentage: 58,
    ),
    const PopularItemModel(
      itemCode: 'RIG-OSC',
      itemName: 'Osiloskop Digital Rigol',
      brand: 'Rigol',
      model: 'Digital Oscilloscope',
      borrowCount: 11,
      percentage: 40,
    ),
  ];

  static List<PopularItemModel> get monthlyPopularItems => [
    const PopularItemModel(
      itemCode: 'SAN-CD800A',
      itemName: 'Multimeter Digital Sanwa CD800a',
      brand: 'Sanwa',
      model: 'CD800a',
      borrowCount: 96,
      percentage: 92,
    ),
    const PopularItemModel(
      itemCode: 'KYR-2002PA',
      itemName: 'Tang Ampere Kyoritsu 2002PA',
      brand: 'Kyoritsu',
      model: '2002PA',
      borrowCount: 74,
      percentage: 75,
    ),
    const PopularItemModel(
      itemCode: 'MEG-MIT420',
      itemName: 'Earth Resistance Tester Megger',
      brand: 'Megger',
      model: 'MIT420',
      borrowCount: 58,
      percentage: 58,
    ),
    const PopularItemModel(
      itemCode: 'RIG-OSC',
      itemName: 'Osiloskop Digital Rigol',
      brand: 'Rigol',
      model: 'Digital Oscilloscope',
      borrowCount: 42,
      percentage: 40,
    ),
  ];

  static List<ActiveBorrowerModel> get activeBorrowers => [
    const ActiveBorrowerModel(
      initials: 'AR',
      borrowerName: 'Ahmad Rifai',
      borrowerRole: 'Teknisi Listrik Industri',
      borrowingCount: 84,
      punctualityPercentage: 98,
    ),
    const ActiveBorrowerModel(
      initials: 'HK',
      borrowerName: 'Hendra Kusuma, S.Pd.',
      borrowerRole: 'Guru Kejuruan Listrik SMK',
      borrowingCount: 68,
      punctualityPercentage: 100,
    ),
    const ActiveBorrowerModel(
      initials: 'BS',
      borrowerName: 'Bambang Setiawan',
      borrowerRole: 'Instruktur Otomasi Industri',
      borrowingCount: 52,
      punctualityPercentage: 95,
    ),
  ];

  static List<RecentActivityModel> get recentActivities => [
    const RecentActivityModel(
      activityId: 'ACT-001',
      borrowerName: 'Ahmad Rifai',
      borrowerRole: 'Teknisi Listrik',
      itemName: 'Multimeter Digital Fluke 87V',
      equipmentCode: 'FLK-87V-001',
      activityTime: 'Hari ini, 10:15 WIB',
      status: 'Dipinjam',
    ),
    const RecentActivityModel(
      activityId: 'ACT-002',
      borrowerName: 'Hendra Kusuma',
      borrowerRole: 'Guru Kejuruan Listrik',
      itemName: 'Tang Ampere Kyoritsu 2002PA',
      equipmentCode: 'SNW-700-004',
      activityTime: 'Kemarin, 14:30 WIB',
      status: 'Dikembalikan',
    ),
    const RecentActivityModel(
      activityId: 'ACT-003',
      borrowerName: 'Dedi Wahyudi',
      borrowerRole: 'Teknisi Listrik',
      itemName: 'Insulation Tester Megger MIT420',
      equipmentCode: null,
      activityTime: 'Terlambat 2 hari',
      status: 'Terlambat',
    ),
  ];
}
