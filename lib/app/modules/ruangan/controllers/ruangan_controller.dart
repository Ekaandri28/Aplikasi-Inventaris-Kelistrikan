import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum RuanganStatusType { ready, maintenance, repair }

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

  // Filter ketersediaan alat.
  final RxString selectedAvailability = 'Semua'.obs;

  // Filter kondisi perawatan.
  final RxString selectedMaintenance = 'Semua Kondisi'.obs;

  // Pengurutan daftar ruangan.
  final RxString selectedSort = 'Default'.obs;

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
  // STATUS FILTER
  // =========================

  bool get hasActiveFilters =>
      selectedAvailability.value != 'Semua' ||
      selectedMaintenance.value != 'Semua Kondisi' ||
      selectedSort.value != 'Default';

  void applyFilters({
    required String availability,
    required String maintenance,
    required String sort,
  }) {
    selectedAvailability.value = availability;
    selectedMaintenance.value = maintenance;
    selectedSort.value = sort;
  }

  void resetFilters() {
    selectedAvailability.value = 'Semua';
    selectedMaintenance.value = 'Semua Kondisi';
    selectedSort.value = 'Default';
  }

  // =========================
  // SEARCH & FILTER RESULT
  // =========================

  List<RuanganData> get filteredRooms {
    final query = searchQuery.value.toLowerCase().trim();

    final result = rooms.where((room) {
      final matchesSearch =
          query.isEmpty ||
          room.name.toLowerCase().contains(query) ||
          room.description.toLowerCase().contains(query) ||
          room.personInCharge.toLowerCase().contains(query) ||
          room.status.toLowerCase().contains(query);

      final percentage = room.percentage;

      final matchesAvailability = switch (selectedAvailability.value) {
        'Lengkap' => percentage == 100,
        'Hampir Lengkap' => percentage >= 70 && percentage < 100,
        'Ketersediaan Rendah' => percentage < 70,
        _ => true,
      };

      final matchesMaintenance = switch (selectedMaintenance.value) {
        'Perawatan Rutin' => room.statusType == RuanganStatusType.maintenance,
        'Perlu Perbaikan' => room.statusType == RuanganStatusType.repair,
        _ => true,
      };

      return matchesSearch && matchesAvailability && matchesMaintenance;
    }).toList();

    switch (selectedSort.value) {
      case 'Nama A–Z':
        result.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;

      case 'Nama Z–A':
        result.sort(
          (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
        );
        break;

      case 'Ketersediaan Tertinggi':
        result.sort((a, b) => b.percentage.compareTo(a.percentage));
        break;

      case 'Ketersediaan Terendah':
        result.sort((a, b) => a.percentage.compareTo(b.percentage));
        break;

      case 'Jumlah Alat Terbanyak':
        result.sort((a, b) => b.total.compareTo(a.total));
        break;

      case 'Jumlah Alat Tersedikit':
        result.sort((a, b) => a.total.compareTo(b.total));
        break;
    }

    return result;
  }

  // =========================
  // SEARCH
  // =========================

  void searchRooms(String value) {
    searchQuery.value = value;
  }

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
