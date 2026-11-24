import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum RuanganStatusType {
  ready,
  maintenance,
  repair,
}

class RuanganData {
  final String name;
  final String description;
  final String status;
  final String personInCharge;

  final int available;
  final int total;

  final IconData icon;
  final Color iconBackground;
  final Color iconBorder;
  final Color iconColor;
  final Color progressColor;

  final RuanganStatusType statusType;

  const RuanganData({
    required this.name,
    required this.description,
    required this.status,
    required this.personInCharge,
    required this.available,
    required this.total,
    required this.icon,
    required this.iconBackground,
    required this.iconBorder,
    required this.iconColor,
    required this.progressColor,
    required this.statusType,
  });

  int get percentage {
    if (total == 0) return 0;
    return ((available / total) * 100).round();
  }
}

class RuanganController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'Semua'.obs;

  // =========================
  // FILTER RUANGAN
  // =========================

  final List<String> filters = [
    'Semua',
    'Siap Pakai',
    'Lengkap',
    'Perawatan Rutin',
    'Perlu Perbaikan',
  ];

  // =========================
  // DATA RUANGAN
  // =========================

  final List<RuanganData> rooms = const [
    RuanganData(
      name: 'Lab Pengukuran Listrik',
      description: 'Lab Kalibrasi & Metering • Gd. Listrik Lt. 1',
      status: 'Siap Pakai',
      personInCharge: 'Ir. Bambang, M.T.',
      available: 12,
      total: 12,
      icon: Icons.electrical_services_rounded,
      iconBackground: Color(0xFFCCFBF1),
      iconBorder: Color(0xFF99F6E4),
      iconColor: Color(0xFF0D9488),
      progressColor: Color(0xFF0D9488),
      statusType: RuanganStatusType.ready,
    ),
    RuanganData(
      name: 'Lab Instalasi Tenaga Listrik',
      description: 'Bengkel Panel & Instalasi • Gd. B Lt. 1',
      status: 'Lengkap',
      personInCharge: 'Dedi Supriadi, S.T.',
      available: 10,
      total: 10,
      icon: Icons.electrical_services_rounded,
      iconBackground: Color(0xFFCCFBF1),
      iconBorder: Color(0xFF99F6E4),
      iconColor: Color(0xFF0D9488),
      progressColor: Color(0xFF0D9488),
      statusType: RuanganStatusType.ready,
    ),
    RuanganData(
      name: 'Lab Otomasi & Kontrol (PLC)',
      description: 'PLC & Motor Drive • Gd. B Lt. 2',
      status: 'Perawatan Rutin',
      personInCharge: 'Hendra Kusuma, S.Pd.',
      available: 8,
      total: 9,
      icon: Icons.settings_suggest_rounded,
      iconBackground: Color(0xFFFFFBEB),
      iconBorder: Color(0xFFFDE68A),
      iconColor: Color(0xFFD97706),
      progressColor: Color(0xFFF59E0B),
      statusType: RuanganStatusType.maintenance,
    ),
    RuanganData(
      name: 'Lab Elektronika Daya',
      description: 'Mikroprosesor & Instrumentasi • Gd. C Lt. 1',
      status: 'Siap Pakai',
      personInCharge: 'Rina Wulandari, S.T.',
      available: 11,
      total: 11,
      icon: Icons.memory_rounded,
      iconBackground: Color(0xFFCCFBF1),
      iconBorder: Color(0xFF99F6E4),
      iconColor: Color(0xFF0D9488),
      progressColor: Color(0xFF0D9488),
      statusType: RuanganStatusType.ready,
    ),
    RuanganData(
      name: 'Bengkel Mesin Listrik',
      description: 'Gulung Dinamo & Fabrikasi • Gd. D Lt. 1',
      status: '1 Perlu Perbaikan',
      personInCharge: 'Agus Santoso, S.ST.',
      available: 5,
      total: 6,
      icon: Icons.handyman_rounded,
      iconBackground: Color(0xFFFFF1F2),
      iconBorder: Color(0xFFFECDD3),
      iconColor: Color(0xFFE11D48),
      progressColor: Color(0xFFF43F5E),
      statusType: RuanganStatusType.repair,
    ),
  ];

  // =========================
  // SEARCH & FILTER RESULT
  // =========================

  List<RuanganData> get filteredRooms {
    final query = searchQuery.value.toLowerCase().trim();
    final filter = selectedFilter.value;

    return rooms.where((room) {
      final matchesSearch = query.isEmpty ||
          room.name.toLowerCase().contains(query) ||
          room.description.toLowerCase().contains(query) ||
          room.personInCharge.toLowerCase().contains(query) ||
          room.status.toLowerCase().contains(query);

      bool matchesFilter;

      switch (filter) {
        case 'Siap Pakai':
          matchesFilter = room.status == 'Siap Pakai';
          break;

        case 'Lengkap':
          matchesFilter = room.status == 'Lengkap';
          break;

        case 'Perawatan Rutin':
          matchesFilter = room.statusType == RuanganStatusType.maintenance;
          break;

        case 'Perlu Perbaikan':
          matchesFilter = room.statusType == RuanganStatusType.repair;
          break;

        default:
          matchesFilter = true;
      }

      return matchesSearch && matchesFilter;
    }).toList();
  }

  // =========================
  // SEARCH
  // =========================

  void searchRooms(String value) {
    searchQuery.value = value;
  }

  // =========================
  // CHANGE FILTER
  // =========================

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  // =========================
  // CLEAR SEARCH
  // =========================

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}