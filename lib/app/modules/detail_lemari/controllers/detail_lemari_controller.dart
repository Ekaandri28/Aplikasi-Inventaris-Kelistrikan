import 'package:get/get.dart';

import '../../../data/models/detail_lemari/detail_lemari_model.dart';
import '../../../data/repositories/detail_lemari_repository.dart';

class DetailLemariController extends GetxController {
  DetailLemariController({required this.repository});

  final DetailLemariRepository repository;

  final RxSet<String> expandedItems = <String>{}.obs;
  final RxSet<String> expandedUnits = <String>{}.obs;

  final RxString selectedSection = 'Lihat Alat'.obs;
  final RxString selectedHistoryFilter = 'Semua'.obs;

  late DetailLemariResponseModel detailData;
  String? selectedNamaBarang;

  void changeSection(String section) {
    selectedSection.value = section;
  }

  void changeHistoryFilter(String filter) {
    selectedHistoryFilter.value = filter;
  }

  void toggleItem(String kodeBarang) {
    if (expandedItems.contains(kodeBarang)) {
      expandedItems.remove(kodeBarang);
    } else {
      expandedItems.add(kodeBarang);
    }
  }

  bool isItemExpanded(String kodeBarang) => expandedItems.contains(kodeBarang);

  String unitKey(String kodeBarang, int unitNumber) =>
      '$kodeBarang-unit-$unitNumber';

  void toggleUnit(String kodeBarang, int unitNumber) {
    final key = unitKey(kodeBarang, unitNumber);

    if (expandedUnits.contains(key)) {
      expandedUnits.remove(key);
    } else {
      expandedUnits.add(key);
    }
  }

  bool isUnitExpanded(String kodeBarang, int unitNumber) =>
      expandedUnits.contains(unitKey(kodeBarang, unitNumber));

  Map<String, dynamic> get cabinet => {
    'kodeLemari': detailData.cabinet.cabinetCode,
    'namaLemari': detailData.cabinet.cabinetName,
    'lokasiRak': detailData.cabinet.locationInRoom,
    'deskripsi': detailData.cabinet.description,
    'namaRuangan': detailData.cabinet.roomName,
  };

  List<Map<String, dynamic>> get items {
    return detailData.items.map((item) {
      return {
        'kodeBarang': item.itemCode,
        'namaBarang': item.itemName,
        'deskripsi': item.description,
        'merek': item.brand,
        'model': item.model,
        'rak': item.locationInRoom,
        'ready': item.readyUnits,
        'dipinjam': item.borrowedUnits,
        'maintenance': item.maintenanceUnits,
        'total': item.totalUnits,
      };
    }).toList();
  }

  List<Map<String, dynamic>> get visibleItems {
    final selectedName = selectedNamaBarang?.trim() ?? '';

    if (selectedName.isEmpty) return items;

    final selectedTokens = _nameTokens(selectedName);

    if (selectedTokens.isEmpty) return items;

    return items.where((item) {
      final groupName = item['namaBarang']?.toString() ?? '';
      final groupTokens = _nameTokens(groupName);

      return selectedTokens.every(groupTokens.contains);
    }).toList();
  }

  List<String> _nameTokens(String value) {
    return RegExp(r'[a-z0-9]+')
        .allMatches(value.toLowerCase())
        .map((match) => match.group(0)!)
        .toList();
  }

  List<Map<String, dynamic>> getUnits(String kodeBarang) {
    final item = _findItem(kodeBarang);
    if (item == null) return [];

    return item.units.map((unit) {
      return {
        'status': unit.status,
        'idEquipment': unit.idEquipment,
        'serialNumber': unit.serialNumber,
        'assetId': unit.assetTag,
        'spesifikasi': unit.specifications,
        'activeLoan': unit.activeLoan,
        'lastLoan': unit.lastLoan,
        'kodeBarang': item.itemCode,
        'merek': item.brand,
        'model': item.model,
      };
    }).toList();
  }

  DetailLemariItemModel? _findItem(String kodeBarang) {
    for (final item in detailData.items) {
      if (item.itemCode == kodeBarang) return item;
    }
    return null;
  }

  bool get isSingleItemView => visibleItems.length == 1;

  int get totalJenisBarang =>
      isSingleItemView ? 1 : detailData.summary.totalItemTypes;

  int get totalUnits => isSingleItemView
      ? visibleItems.first['total'] as int
      : detailData.summary.totalUnits;

  int get totalReady => isSingleItemView
      ? visibleItems.first['ready'] as int
      : detailData.summary.readyUnits;

  int get totalDipinjam => isSingleItemView
      ? visibleItems.first['dipinjam'] as int
      : detailData.summary.borrowedUnits;

  int get totalMaintenance => isSingleItemView
      ? visibleItems.first['maintenance'] as int
      : detailData.summary.maintenanceUnits;

  int get totalSiapPakai => totalReady;
  int get totalRusak => totalMaintenance;

  int totalItemUnits(Map<String, dynamic> item) => item['total'] as int? ?? 0;

  List<Map<String, dynamic>> get allHistoryUnits {
    final result = <Map<String, dynamic>>[];

    for (final item in visibleItems) {
      result.addAll(getUnits(item['kodeBarang'] as String));
    }

    return result;
  }

  List<Map<String, dynamic>> get filteredHistoryUnits {
    final filter = selectedHistoryFilter.value;

    if (filter == 'Semua') return allHistoryUnits;

    return allHistoryUnits.where((unit) => unit['status'] == filter).toList();
  }

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;
    final args = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};

    final roomName =
        args['namaRuangan']?.toString() ?? args['room_name']?.toString() ?? '';

    final cabinetName =
        args['namaLemari']?.toString() ??
        args['cabinet_name']?.toString() ??
        '';

    selectedNamaBarang = args['selectedNamaBarang']?.toString();

    detailData = repository.getDetailLemariData(
      roomName: roomName,
      cabinetName: cabinetName,
    );
  }
}
