import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/barang/barang_model.dart';
import '../../../data/repositories/barang_repository.dart';

class BarangController extends GetxController {
  BarangController({required this.repository});

  final BarangRepository repository;

  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final RxInt visibleItemCount = 8.obs;
  final RxBool isLoadingMore = false.obs;

  static const int pageSize = 8;

  final RxString searchQuery = ''.obs;
  final RxString selectedRoom = ''.obs;
  final RxString selectedStatus = ''.obs;
  final RxString selectedCabinet = ''.obs;
  final RxString selectedBrand = ''.obs;
  final RxString selectedItemName = ''.obs;

  late final BarangResponseModel barangResponse;

  late final BarangSummaryModel summary;

  late final BarangFilterOptionsModel filterOptions;

  late final BarangSearchModel searchConfig;

  late final List<BarangModel> barangGroups;

  late final List<BarangItemModel> items;

  String get allRoomLabel =>
      filterOptions.roomName.firstWhere((option) => option.value == null).label;

  String get allStatusLabel =>
      filterOptions.status.firstWhere((option) => option.value == null).label;

  List<String> get roomFilters =>
      filterOptions.roomName.map((option) => option.label).toList();

  String get allCabinetLabel => 'Semua Lemari';
  String get allBrandLabel => 'Semua Merek';
  String get allItemNameLabel => 'Semua Jenis Alat';

  List<String> get cabinetFilters => [
    allCabinetLabel,
    ...barangGroups.map((group) => group.cabinetName).toSet(),
  ];

  List<String> get brandFilters => [
    allBrandLabel,
    ...barangGroups.map((group) => group.brand).toSet(),
  ];

  List<String> get itemNameFilters => [
    allItemNameLabel,
    ...barangGroups.map((group) => group.itemName).toSet(),
  ];

  int get activeFilterCount {
    return [
      selectedRoom.value != allRoomLabel,
      selectedStatus.value != allStatusLabel,
      selectedCabinet.value != allCabinetLabel,
      selectedBrand.value != allBrandLabel,
      selectedItemName.value != allItemNameLabel,
    ].where((active) => active).length;
  }

  List<Map<String, String>> get statusFilters => filterOptions.status
      .map(
        (option) => {
          'label': option.label,
          'value': option.value ?? allStatusLabel,
        },
      )
      .toList();

  @override
  void onInit() {
    super.onInit();

    barangResponse = repository.getBarangData();
    summary = barangResponse.summary;
    filterOptions = barangResponse.filterOptions;
    searchConfig = barangResponse.search;
    barangGroups = barangResponse.data;
    items = barangResponse.items;

    selectedRoom.value = allRoomLabel;
    selectedStatus.value = allStatusLabel;
    selectedCabinet.value = allCabinetLabel;
    selectedBrand.value = allBrandLabel;
    selectedItemName.value = allItemNameLabel;

    scrollController.addListener(_handleScroll);
  }

  List<BarangItemModel> get visibleItems {
    return filteredItems.take(visibleItemCount.value).toList();
  }

  bool get hasMoreItems => visibleItemCount.value < filteredItems.length;

  void _handleScroll() {
    if (!scrollController.hasClients || isLoadingMore.value || !hasMoreItems) {
      return;
    }

    if (scrollController.position.extentAfter < 350) {
      loadMoreItems();
    }
  }

  Future<void> loadMoreItems() async {
    if (isLoadingMore.value || !hasMoreItems) return;

    isLoadingMore.value = true;

    await Future.delayed(const Duration(milliseconds: 650));

    final nextCount = visibleItemCount.value + pageSize;
    visibleItemCount.value = nextCount > filteredItems.length
        ? filteredItems.length
        : nextCount;

    isLoadingMore.value = false;
  }

  void _resetPagination() {
    visibleItemCount.value = pageSize;

    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
  }

  BarangModel? _findGroupForUnit(String idEquipment) {
    for (final group in barangGroups) {
      final matchingUnit = group.units.any(
        (unit) => unit.idEquipment == idEquipment,
      );

      if (matchingUnit) return group;
    }

    return null;
  }

  List<BarangItemModel> get filteredItems {
    final query = searchQuery.value.trim().toLowerCase();
    final room = selectedRoom.value;
    final status = selectedStatus.value;
    final cabinet = selectedCabinet.value;
    final brand = selectedBrand.value;
    final itemName = selectedItemName.value;

    return items.where((item) {
      final group = _findGroupForUnit(item.idEquipment);

      final searchableValues = <String, String>{
        'id_equipment': item.idEquipment,
        'item_name': item.itemName,
        'status': item.status,
        'room_name': item.location.roomName,
        'cabinet_name': item.location.cabinetName,
        'location_in_room': item.location.locationInRoom,
        'item_code': group?.itemCode ?? '',
        'brand': group?.brand ?? '',
      };

      final searchableText = searchConfig.searchFields
          .map((field) => searchableValues[field] ?? '')
          .join(' ')
          .toLowerCase();

      final matchesSearch = query.isEmpty || searchableText.contains(query);

      final matchesRoom =
          room == allRoomLabel ||
          item.location.roomName.trim().toLowerCase() ==
              room.trim().toLowerCase();

      final matchesStatus = status == allStatusLabel || item.status == status;

      final matchesCabinet =
          cabinet == allCabinetLabel || item.location.cabinetName == cabinet;

      final matchesBrand = brand == allBrandLabel || group?.brand == brand;

      final matchesItemName =
          itemName == allItemNameLabel || item.itemName == itemName;

      return matchesSearch &&
          matchesRoom &&
          matchesStatus &&
          matchesCabinet &&
          matchesBrand &&
          matchesItemName;
    }).toList();
  }

  void searchBarang(String value) {
    searchQuery.value = value;
    _resetPagination();
  }

  void changeRoomFilter(String value) {
    selectedRoom.value = value;
    _resetPagination();
  }

  void changeStatusFilter(String value) {
    selectedStatus.value = value;
    _resetPagination();
  }

  void applyAdvancedFilters({
    required String room,
    required String cabinet,
    required String brand,
    required String itemName,
  }) {
    selectedRoom.value = room;
    selectedCabinet.value = cabinet;
    selectedBrand.value = brand;
    selectedItemName.value = itemName;
    _resetPagination();
  }

  void resetFilters() {
    searchController.clear();
    searchQuery.value = '';
    selectedRoom.value = allRoomLabel;
    selectedStatus.value = allStatusLabel;
    selectedCabinet.value = allCabinetLabel;
    selectedBrand.value = allBrandLabel;
    selectedItemName.value = allItemNameLabel;
    _resetPagination();
  }

  @override
  void onClose() {
    searchController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
