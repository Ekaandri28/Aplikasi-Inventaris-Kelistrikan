import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/providers/dummy/barang_data_dummy.dart';

class PeminjamController extends GetxController {
  final searchController = ''.obs;
  final ScrollController scrollController = ScrollController();
  final visibleItemCount = 8.obs;
  final isLoadingMore = false.obs;

  static const int pageSize = 8;
  final expandedPeminjam = <String>{}.obs;
  final selectedFilter = 'Semua'.obs;
  final selectedSort = 'Terbaru'.obs;
  final selectedPeriod = 'Semua Periode'.obs;

  static const List<Map<String, String>> periodFilters = [
    {'value': 'Semua Periode', 'label': 'Semua Periode'},
    {'value': 'Hari Ini', 'label': 'Hari Ini'},
    {'value': '7 Hari Terakhir', 'label': '7 Hari Terakhir'},
    {'value': '30 Hari Terakhir', 'label': '30 Hari Terakhir'},
  ];

  static const Map<String, dynamic> _filterConfig = {
    'status_filters': [
      {'value': 'Semua', 'label': 'Semua'},
      {'value': 'Dipinjam', 'label': 'Sedang Dipinjam'},
      {'value': 'Terlambat', 'label': 'Terlambat'},
      {'value': 'Dikembalikan', 'label': 'Dikembalikan'},
    ],
    'sort_filters': [
      {'value': 'Terbaru', 'label': 'Terbaru'},
      {'value': 'Terlama', 'label': 'Terlama'},
      {'value': 'Tenggat Terdekat', 'label': 'Tenggat Terdekat'},
      {'value': 'Tenggat Terjauh', 'label': 'Tenggat Terjauh'},
    ],
    'search': {
      'placeholder': 'Cari nama, ID peminjam, atau kode alat...',
      'searchable_fields': [
        'full_name',
        'id_user',
        'item_name',
        'id_equipment',
      ],
    },
  };

  List<Map<String, dynamic>> get statusFilters =>
      List<Map<String, dynamic>>.from(_filterConfig['status_filters'] as List);

  List<Map<String, dynamic>> get sortFilters =>
      List<Map<String, dynamic>>.from(_filterConfig['sort_filters'] as List);

  String get searchPlaceholder =>
      (_filterConfig['search'] as Map<String, dynamic>)['placeholder']
          .toString();

  List<String> get searchableFields => List<String>.from(
    (_filterConfig['search'] as Map<String, dynamic>)['searchable_fields'],
  );

  List<String> get filters =>
      statusFilters.map((filter) => filter['value'].toString()).toList();

  final peminjamList = <Map<String, dynamic>>[].obs;

  static const List<int> _colors = [
    0xFF5969E6,
    0xFF0D9488,
    0xFFEA580C,
    0xFF7C3AED,
    0xFF2563EB,
    0xFF0891B2,
  ];

  int get totalAlatDipinjam =>
      BarangMockProvider.barangData.summary.borrowedUnits;

  @override
  void onInit() {
    super.onInit();
    _loadPeminjam();
    scrollController.addListener(_handleScroll);
  }

  void _loadPeminjam() {
    final items = BarangMockProvider.barangData.items;

    final activeItems = items
        .where((item) => item.status == 'Dipinjam' && item.activeLoan != null)
        .toList();

    final grouped = <String, List<dynamic>>{};

    for (final item in activeItems) {
      final loan = item.activeLoan!;
      final borrowerName = loan['namaPeminjam']?.toString() ?? '';

      if (borrowerName.isEmpty) continue;

      grouped.putIfAbsent(borrowerName, () => []).add(item);
    }

    final result = <Map<String, dynamic>>[];
    var index = 0;

    for (final entry in grouped.entries) {
      final borrowerName = entry.key;
      final borrowerItems = entry.value;
      final initials = borrowerName
          .trim()
          .split(RegExp(r'\s+'))
          .where((part) => part.isNotEmpty)
          .take(2)
          .map((part) => part[0].toUpperCase())
          .join();

      final alat = borrowerItems.asMap().entries.map((entry) {
        final itemIndex = entry.key;
        final item = entry.value;
        final loan = item.activeLoan!;
        final dueDate = loan['tenggatPengembalian']?.toString() ?? '-';
        final isLate = index == 0 && itemIndex == 0;

        return <String, dynamic>{
          'nama': item.itemName,
          'kode': item.idEquipment,
          'tanggal': 'Batas: $dueDate',
          'waktuPinjam': loan['waktuPinjam']?.toString() ?? '-',
          'status': isLate ? 'Terlambat' : 'Dipinjam',
          'jenis': isLate
              ? 'terlambat'
              : index.isEven
              ? 'aktif'
              : 'aktifMint',
        };
      }).toList();

      final overdueUnits = index == 0 ? 1 : 0;

      result.add({
        'id': 'PEMINJAM-${(index + 1).toString().padLeft(3, '0')}',
        'inisial': initials,
        'nama': borrowerName,
        'identitas': '—',
        'status': overdueUnits > 0 ? 'Terlambat' : 'Dipinjam',
        'statusLabel': overdueUnits > 0 ? 'Terlambat' : 'Dipinjam',
        'jumlahAlat': alat.length,
        'terlambat': overdueUnits,
        'dipinjam': alat.length,
        'warna': _colors[index % _colors.length],
        'alat': alat,
      });

      index++;
    }

    peminjamList.assignAll(result);
  }

  List<Map<String, dynamic>> get visiblePeminjam =>
      filteredPeminjam.take(visibleItemCount.value).toList();

  bool get hasMorePeminjam => visibleItemCount.value < filteredPeminjam.length;

  void _handleScroll() {
    if (!scrollController.hasClients ||
        isLoadingMore.value ||
        !hasMorePeminjam) {
      return;
    }

    if (scrollController.position.extentAfter < 350) {
      loadMorePeminjam();
    }
  }

  Future<void> loadMorePeminjam() async {
    if (isLoadingMore.value || !hasMorePeminjam) return;

    isLoadingMore.value = true;
    await Future.delayed(const Duration(milliseconds: 650));

    final nextCount = visibleItemCount.value + pageSize;
    final total = filteredPeminjam.length;

    visibleItemCount.value = nextCount > total ? total : nextCount;
    isLoadingMore.value = false;
  }

  void _resetPagination() {
    visibleItemCount.value = pageSize;

    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
  }

  DateTime? _parseItemDate(Map<String, dynamic> item) {
    return _parseDateText(item['tanggal']?.toString());
  }

  DateTime? _parseLoanDate(Map<String, dynamic> item) {
    return _parseDateText(item['waktuPinjam']?.toString());
  }

  DateTime? _parseDateText(String? raw) {
    final text = raw ?? '';

    final match = RegExp(
      r'(\d{1,2})\s+(Jan|Feb|Mar|Apr|Mei|Jun|Jul|Agu|Sep|Okt|Nov|Des)'
      r'(?:\s+(\d{4}))?',
      caseSensitive: false,
    ).firstMatch(text);

    if (match == null) return null;

    const months = {
      'jan': 1,
      'feb': 2,
      'mar': 3,
      'apr': 4,
      'mei': 5,
      'jun': 6,
      'jul': 7,
      'agu': 8,
      'sep': 9,
      'okt': 10,
      'nov': 11,
      'des': 12,
    };

    final day = int.tryParse(match.group(1)!);
    final month = months[match.group(2)!.toLowerCase()];
    final year = int.tryParse(match.group(3) ?? '');

    if (day == null || month == null) return null;

    return DateTime(year ?? DateTime.now().year, month, day);
  }

  List<DateTime> _datesForPeminjam(Map<String, dynamic> peminjam) {
    final alat = peminjam['alat'] as List<dynamic>? ?? [];

    return alat
        .whereType<Map<String, dynamic>>()
        .map(_parseItemDate)
        .whereType<DateTime>()
        .toList();
  }

  List<DateTime> _loanDatesForPeminjam(Map<String, dynamic> peminjam) {
    final alat = peminjam['alat'] as List<dynamic>? ?? [];

    return alat
        .whereType<Map<String, dynamic>>()
        .map(_parseLoanDate)
        .whereType<DateTime>()
        .toList();
  }

  DateTime? _latestDate(Map<String, dynamic> peminjam) {
    final dates = _datesForPeminjam(peminjam);
    if (dates.isEmpty) return null;

    return dates.reduce((a, b) => a.isAfter(b) ? a : b);
  }

  DateTime? _earliestDate(Map<String, dynamic> peminjam) {
    final dates = _datesForPeminjam(peminjam);
    if (dates.isEmpty) return null;

    return dates.reduce((a, b) => a.isBefore(b) ? a : b);
  }

  DateTime? _latestLoanDate(Map<String, dynamic> peminjam) {
    final dates = _loanDatesForPeminjam(peminjam);
    if (dates.isEmpty) return null;

    return dates.reduce((a, b) => a.isAfter(b) ? a : b);
  }

  DateTime? _earliestLoanDate(Map<String, dynamic> peminjam) {
    final dates = _loanDatesForPeminjam(peminjam);
    if (dates.isEmpty) return null;

    return dates.reduce((a, b) => a.isBefore(b) ? a : b);
  }

  bool _matchesSelectedPeriod(Map<String, dynamic> peminjam) {
    final period = selectedPeriod.value;

    if (period == 'Semua Periode') return true;

    final dates = _loanDatesForPeminjam(peminjam);
    if (dates.isEmpty) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return dates.any((date) {
      final transactionDate = DateTime(date.year, date.month, date.day);

      switch (period) {
        case 'Hari Ini':
          return transactionDate == today;

        case '7 Hari Terakhir':
          return !transactionDate.isBefore(
                today.subtract(const Duration(days: 6)),
              ) &&
              !transactionDate.isAfter(today);

        case '30 Hari Terakhir':
          return !transactionDate.isBefore(
                today.subtract(const Duration(days: 29)),
              ) &&
              !transactionDate.isAfter(today);

        default:
          return true;
      }
    });
  }

  List<Map<String, dynamic>> get filteredPeminjam {
    final keyword = searchController.value.toLowerCase().trim();

    final result = peminjamList.where((peminjam) {
      final alat = peminjam['alat'] as List<dynamic>;

      final cocokPencarian =
          keyword.isEmpty ||
          searchableFields.any((field) {
            switch (field) {
              case 'full_name':
                return peminjam['nama'].toString().toLowerCase().contains(
                  keyword,
                );

              case 'id_user':
                return peminjam['identitas'].toString().toLowerCase().contains(
                  keyword,
                );

              case 'item_name':
                return alat.any(
                  (item) =>
                      item['nama'].toString().toLowerCase().contains(keyword),
                );

              case 'id_equipment':
                return alat.any(
                  (item) =>
                      item['kode'].toString().toLowerCase().contains(keyword),
                );

              default:
                return false;
            }
          });

      final status = peminjam['status'].toString();

      final cocokStatus =
          selectedFilter.value == 'Semua' ||
          (selectedFilter.value == 'Dipinjam' && status == 'Dipinjam') ||
          (selectedFilter.value == 'Terlambat' &&
              (peminjam['terlambat'] as int) > 0) ||
          (selectedFilter.value == 'Dikembalikan' && status == 'Dikembalikan');

      final cocokPeriode = _matchesSelectedPeriod(peminjam);

      return cocokPencarian && cocokStatus && cocokPeriode;
    }).toList();

    switch (selectedSort.value) {
      case 'Terbaru':
        result.sort((a, b) {
          final dateA = _latestLoanDate(a);
          final dateB = _latestLoanDate(b);

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateB.compareTo(dateA);
        });
        break;

      case 'Terlama':
        result.sort((a, b) {
          final dateA = _earliestLoanDate(a);
          final dateB = _earliestLoanDate(b);

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateA.compareTo(dateB);
        });
        break;

      case 'Tenggat Terdekat':
        result.sort((a, b) {
          final dateA = _earliestDate(a);
          final dateB = _earliestDate(b);

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateA.compareTo(dateB);
        });
        break;

      case 'Tenggat Terjauh':
        result.sort((a, b) {
          final dateA = _latestDate(a);
          final dateB = _latestDate(b);

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateB.compareTo(dateA);
        });
        break;
    }

    return result;
  }

  void updateSearch(String value) {
    searchController.value = value;
    _resetPagination();
  }

  void changeFilter(String value) {
    if (filters.contains(value)) {
      selectedFilter.value = value;
      _resetPagination();
    }
  }

  void applyFilters({
    required String status,
    required String period,
    required String sort,
  }) {
    if (filters.contains(status)) selectedFilter.value = status;

    if (periodFilters.any((item) => item['value'] == period)) {
      selectedPeriod.value = period;
    }

    if (sortFilters.any((item) => item['value'] == sort)) {
      selectedSort.value = sort;
    }

    _resetPagination();
  }

  void resetFilters() {
    selectedFilter.value = 'Semua';
    selectedPeriod.value = 'Semua Periode';
    selectedSort.value = 'Terbaru';
    _resetPagination();
  }

  void toggleExpanded(String id) {
    if (expandedPeminjam.contains(id)) {
      expandedPeminjam.remove(id);
    } else {
      expandedPeminjam.add(id);
    }
  }

  bool isExpanded(String id) {
    return expandedPeminjam.contains(id);
  }

  void kembalikanBarang(String nama) {
    Get.snackbar(
      'Pengembalian Barang',
      'Proses pengembalian untuk $nama akan dilakukan.',
      snackPosition: SnackPosition.TOP,
    );
  }

  void kirimPeringatan(String nama) {
    Get.snackbar(
      'Peringatan',
      'Peringatan untuk $nama akan diproses.',
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
