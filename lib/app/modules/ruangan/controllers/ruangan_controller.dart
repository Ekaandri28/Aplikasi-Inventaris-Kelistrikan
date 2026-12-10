import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/ruangan/ruangan_model.dart';
import '../../../data/providers/dummy/barang_data_dummy.dart';
import '../../../data/providers/dummy/ruangan_data_dummy.dart';

enum RuanganStatusType { ready, maintenance, repair }

class RuanganData {
  final String name;
  final String description;
  final String status;
  final String personInCharge;
  final int available;
  final int total;
  final List<String> unitStatuses;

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
    required this.unitStatuses,
    required this.icon,
    required this.iconBackground,
    required this.iconBorder,
    required this.iconColor,
    required this.progressColor,
    required this.statusType,
  });

  int get percentage => total == 0 ? 0 : ((available / total) * 100).round();
}

class RuanganController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final visibleItemCount = 3.obs;
  final isLoadingMore = false.obs;

  static const int pageSize = 8;

  final RxString searchQuery = ''.obs;
  final RxString selectedAvailability = 'Semua'.obs;
  final RxString selectedMaintenance = 'Semua Kondisi'.obs;
  final RxString selectedSort = 'Default'.obs;
  final RxString selectedItemType = 'Semua Jenis Barang'.obs;

  late final RuanganResponseModel response;
  late final List<RuanganData> rooms;

  final Map<String, List<String>> _unitStatusesByRoom = {};
  final Map<String, List<String>> _searchableValuesByRoom = {};
  final Map<String, List<String>> _itemNamesByRoom = {};

  RuanganFilterConfigModel get filterConfig => response.filters;

  List<String> get itemTypeOptions {
    final names =
        BarangMockProvider.barangData.data
            .map((item) => item.itemName)
            .toSet()
            .toList()
          ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return ['Semua Jenis Barang', ...names];
  }

  @override
  void onInit() {
    super.onInit();

    final barang = BarangMockProvider.barangData;
    response = RuanganMockProvider.ruanganData;

    for (final group in barang.data) {
      _unitStatusesByRoom.putIfAbsent(group.roomName, () => []);
      _unitStatusesByRoom[group.roomName]!.addAll(
        group.units.map((unit) => unit.status),
      );

      final searchableValues = _searchableValuesByRoom.putIfAbsent(
        group.roomName,
        () => [],
      );

      _itemNamesByRoom.putIfAbsent(group.roomName, () => []);
      _itemNamesByRoom[group.roomName]!.add(group.itemName);

      searchableValues.addAll([
        group.itemCode,
        group.itemName,
        group.brand,
        group.model,
        group.cabinetName,
        group.locationInRoom,
        ...group.units.map((unit) => unit.idEquipment),
      ]);
    }

    rooms = response.data.map(_toRoomCardData).toList();
    scrollController.addListener(_handleScroll);
  }

  RuanganData _toRoomCardData(RuanganModel room) {
    final unitStatuses = _unitStatusesByRoom[room.roomName] ?? [];

    final hasMaintenance = unitStatuses.contains('Maintenance');
    final hasBorrowed = unitStatuses.contains('Dipinjam');

    final iconData = switch (room.roomName) {
      'Lab Otomasi & Kontrol (PLC)' => Icons.settings_suggest_rounded,
      'Lab Elektronika Daya' => Icons.memory_rounded,
      'Bengkel Mesin Listrik' => Icons.handyman_rounded,
      _ => Icons.electrical_services_rounded,
    };

    final statusType = hasMaintenance
        ? RuanganStatusType.maintenance
        : hasBorrowed
        ? RuanganStatusType.ready
        : RuanganStatusType.ready;

    final iconBackground = hasMaintenance
        ? const Color(0xFFFFFBEB)
        : const Color(0xFFCCFBF1);

    final iconBorder = hasMaintenance
        ? const Color(0xFFFDE68A)
        : const Color(0xFF99F6E4);

    final iconColor = hasMaintenance
        ? const Color(0xFFD97706)
        : const Color(0xFF0D9488);

    return RuanganData(
      name: room.roomName,
      description: room.description,
      status: room.status,
      personInCharge: room.personInCharge,
      available: room.available,
      total: room.total,
      unitStatuses: unitStatuses,
      icon: iconData,
      iconBackground: iconBackground,
      iconBorder: iconBorder,
      iconColor: iconColor,
      progressColor: iconColor,
      statusType: statusType,
    );
  }

  List<RuanganData> get visibleRooms =>
      filteredRooms.take(visibleItemCount.value).toList();

  bool get hasMoreRooms => visibleItemCount.value < filteredRooms.length;

  void _handleScroll() {
    if (!scrollController.hasClients || isLoadingMore.value || !hasMoreRooms) {
      return;
    }

    if (scrollController.position.extentAfter < 350) {
      loadMoreRooms();
    }
  }

  Future<void> loadMoreRooms() async {
    if (isLoadingMore.value || !hasMoreRooms) return;

    isLoadingMore.value = true;
    await Future.delayed(const Duration(milliseconds: 650));

    final nextCount = visibleItemCount.value + pageSize;
    final total = filteredRooms.length;

    visibleItemCount.value = nextCount > total ? total : nextCount;
    isLoadingMore.value = false;
  }

  void _resetPagination() {
    visibleItemCount.value = pageSize;

    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
  }

  bool get hasActiveFilters =>
      selectedAvailability.value != 'Semua' ||
      selectedMaintenance.value != 'Semua Kondisi' ||
      selectedSort.value != 'Default' ||
      selectedItemType.value != 'Semua Jenis Barang';

  void applyFilters({
    required String availability,
    required String maintenance,
    required String sort,
    required String itemType,
  }) {
    selectedAvailability.value = availability;
    selectedMaintenance.value = maintenance;
    selectedSort.value = sort;
    selectedItemType.value = itemType;
    _resetPagination();
  }

  void resetFilters() {
    selectedAvailability.value = 'Semua';
    selectedMaintenance.value = 'Semua Kondisi';
    selectedSort.value = 'Default';
    selectedItemType.value = 'Semua Jenis Barang';
    _resetPagination();
  }

  List<RuanganData> get filteredRooms {
    final query = _normalizeQuery(searchQuery.value);

    final result = rooms.where((room) {
      final matchesSearch = _matchesSearch(room, query);
      final matchesAvailability = _matchesAvailability(room);
      final matchesCondition = _matchesCondition(room);
      final matchesItemType = _matchesItemType(room);

      return matchesSearch &&
          matchesAvailability &&
          matchesCondition &&
          matchesItemType;
    }).toList();

    _sortRooms(result);
    return result;
  }

  String _normalizeQuery(String value) {
    final shouldTrim = response.search.trimQuery;
    final query = shouldTrim ? value.trim() : value;

    return response.search.caseSensitive ? query : query.toLowerCase();
  }

  bool _matchesSearch(RuanganData room, String query) {
    if (query.isEmpty) return true;

    final searchableFields = <String, List<String>>{
      'room_name': [room.name],
      'description': [room.description],
      'person_in_charge': [room.personInCharge],
      'status': [room.status, ...room.unitStatuses],
      'item_code': _searchableValuesByRoom[room.name] ?? [],
      'item_name': _searchableValuesByRoom[room.name] ?? [],
      'brand': _searchableValuesByRoom[room.name] ?? [],
      'model': _searchableValuesByRoom[room.name] ?? [],
      'cabinet_name': _searchableValuesByRoom[room.name] ?? [],
      'location_in_room': _searchableValuesByRoom[room.name] ?? [],
      'id_equipment': _searchableValuesByRoom[room.name] ?? [],
    };

    for (final field in response.search.searchFields) {
      final values = searchableFields[field];
      if (values == null) continue;

      for (final value in values) {
        final searchableValue = response.search.caseSensitive
            ? value
            : value.toLowerCase();

        if (response.search.matchType == 'contains' &&
            searchableValue.contains(query)) {
          return true;
        }
      }
    }

    return false;
  }

  bool _matchesAvailability(RuanganData room) {
    final selectedLabel = selectedAvailability.value;

    final option = filterConfig.availability.options.firstWhereOrNull(
      (item) => item.label == selectedLabel,
    );

    if (option == null || option.value == 'all') return true;

    final percentage = room.percentage;
    final min = option.min ?? 0;
    final max = option.max ?? 100;

    return percentage >= min && percentage <= max;
  }

  bool _matchesCondition(RuanganData room) {
    final selectedLabel = selectedMaintenance.value;

    final option = filterConfig.condition.options.firstWhereOrNull(
      (item) => item.label == selectedLabel,
    );

    if (option == null || option.value == 'all') return true;

    return room.unitStatuses.contains(option.value);
  }

  bool _matchesItemType(RuanganData room) {
    final selected = selectedItemType.value;

    if (selected == 'Semua Jenis Barang') return true;

    return (_itemNamesByRoom[room.name] ?? []).contains(selected);
  }

  void _sortRooms(List<RuanganData> result) {
    final option = filterConfig.sort.options.firstWhereOrNull(
      (item) => item.label == selectedSort.value,
    );

    switch (option?.value) {
      case 'name_asc':
        result.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;
      case 'name_desc':
        result.sort(
          (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
        );
        break;
      case 'availability_desc':
        result.sort((a, b) => b.percentage.compareTo(a.percentage));
        break;
      case 'availability_asc':
        result.sort((a, b) => a.percentage.compareTo(b.percentage));
        break;
      case 'total_desc':
        result.sort((a, b) => b.total.compareTo(a.total));
        break;
      case 'total_asc':
        result.sort((a, b) => a.total.compareTo(b.total));
        break;
    }
  }

  void searchRooms(String value) {
    searchQuery.value = value;
    _resetPagination();
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    _resetPagination();
  }

  @override
  void onClose() {
    searchController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
