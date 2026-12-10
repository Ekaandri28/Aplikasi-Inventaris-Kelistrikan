import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/isi_ruangan/isi_ruangan_model.dart';
import '../../../data/providers/dummy/isi_ruangan_data_dummy.dart';

class IsiRuanganController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;

  // FILTER AKTIF
  final RxString selectedStatus = 'Semua Status'.obs;
  final RxString selectedCabinet = 'Semua Lemari'.obs;
  final RxString selectedLocationInRoom = 'Semua Lokasi'.obs;
  final RxString selectedAvailability = 'Semua Ketersediaan'.obs;

  // FILTER SEMENTARA DI BOTTOM SHEET
  final RxString draftStatus = 'Semua Status'.obs;
  final RxString draftCabinet = 'Semua Lemari'.obs;
  final RxString draftLocationInRoom = 'Semua Lokasi'.obs;
  final RxString draftAvailability = 'Semua Ketersediaan'.obs;

  late final Map<String, dynamic> room;
  late final IsiRuanganModel roomData;

  static const List<String> statusOptions = [
    'Semua Status',
    'Ready',
    'Dipinjam',
    'Maintenance',
  ];

  static const List<String> availabilityOptions = [
    'Semua Ketersediaan',
    'Lengkap',
    'Hampir Lengkap',
    'Ketersediaan Rendah',
  ];

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;

    room = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{
            'namaRuangan': 'Ruangan',
            'deskripsi': '',
            'status': 'Belum diketahui',
            'picNama': '-',
          };

    final roomName =
        room['namaRuangan']?.toString() ?? room['room_name']?.toString() ?? '';

    roomData = IsiRuanganMockProvider.getByRoomName(roomName);
  }

  // DATA LEMARI

  List<IsiRuanganCabinetModel> get cabinetModels => roomData.cabinets;

  int get totalCabinets => cabinetModels.length;

  List<String> get cabinetOptions => [
    'Semua Lemari',
    ...cabinetModels.map((cabinet) => cabinet.cabinetName).toSet().toList()
      ..sort(),
  ];

  List<String> get locationOptions => [
    'Semua Lokasi',
    ...cabinetModels
        .map((cabinet) => cabinet.locationInRoom)
        .where((location) => location.trim().isNotEmpty)
        .toSet()
        .toList()
      ..sort(),
  ];

  // ADAPTER DATA UNTUK VIEW

  List<Map<String, dynamic>> get cabinets =>
      cabinetModels.map(_toCabinetMap).toList();

  Map<String, dynamic> _toCabinetMap(IsiRuanganCabinetModel cabinet) {
    return {
      'kodeLemari': '-',
      'namaLemari': cabinet.cabinetName,
      'location_in_room': cabinet.locationInRoom,
      'jumlahBarang': cabinet.totalUnits,
      'jumlahTersedia': cabinet.readyUnits,
      'jumlahDipinjam': cabinet.borrowedUnits,
      'jumlahPerawatan': cabinet.maintenanceUnits,
      'status': cabinet.status,
      'labelAksi': 'Buka Lemari (${cabinet.totalUnits} Unit)',
    };
  }

  // KLASIFIKASI KETERSEDIAAN LEMARI

  String availabilityLabel(IsiRuanganCabinetModel cabinet) {
    if (cabinet.totalUnits == 0) return 'Ketersediaan Rendah';

    final percentage = cabinet.readyUnits / cabinet.totalUnits * 100;

    if (percentage == 100) return 'Lengkap';
    if (percentage >= 70) return 'Hampir Lengkap';

    return 'Ketersediaan Rendah';
  }

  // PENGATURAN FILTER

  void beginFilterEditing() {
    draftStatus.value = selectedStatus.value;
    draftCabinet.value = selectedCabinet.value;
    draftLocationInRoom.value = selectedLocationInRoom.value;
    draftAvailability.value = selectedAvailability.value;
  }

  void applyFilters() {
    selectedStatus.value = draftStatus.value;
    selectedCabinet.value = draftCabinet.value;
    selectedLocationInRoom.value = draftLocationInRoom.value;
    selectedAvailability.value = draftAvailability.value;
  }

  void resetFilters() {
    draftStatus.value = 'Semua Status';
    draftCabinet.value = 'Semua Lemari';
    draftLocationInRoom.value = 'Semua Lokasi';
    draftAvailability.value = 'Semua Ketersediaan';

    selectedStatus.value = 'Semua Status';
    selectedCabinet.value = 'Semua Lemari';
    selectedLocationInRoom.value = 'Semua Lokasi';
    selectedAvailability.value = 'Semua Ketersediaan';

    searchController.clear();
    searchQuery.value = '';
  }

  int get activeFilterCount {
    var count = 0;

    if (selectedStatus.value != 'Semua Status') count++;
    if (selectedCabinet.value != 'Semua Lemari') count++;
    if (selectedLocationInRoom.value != 'Semua Lokasi') count++;
    if (selectedAvailability.value != 'Semua Ketersediaan') count++;

    return count;
  }

  bool get hasActiveFilters => activeFilterCount > 0;

  // PENCARIAN DAN FILTER LEMARI

  List<IsiRuanganCabinetModel> get filteredCabinetModels {
    final query = searchQuery.value.toLowerCase().trim();

    return cabinetModels.where((cabinet) {
      final matchesSearch =
          query.isEmpty ||
          cabinet.cabinetName.toLowerCase().contains(query) ||
          cabinet.locationInRoom.toLowerCase().contains(query) ||
          cabinet.items.any((item) {
            return item.itemCode.toLowerCase().contains(query) ||
                item.itemName.toLowerCase().contains(query) ||
                item.brand.toLowerCase().contains(query) ||
                item.model.toLowerCase().contains(query) ||
                item.units.any(
                  (unit) => unit.idEquipment.toLowerCase().contains(query),
                );
          });

      final matchesStatus =
          selectedStatus.value == 'Semua Status' ||
          cabinet.units.any((unit) => unit.status == selectedStatus.value);

      final matchesCabinet =
          selectedCabinet.value == 'Semua Lemari' ||
          cabinet.cabinetName == selectedCabinet.value;

      final matchesLocation =
          selectedLocationInRoom.value == 'Semua Lokasi' ||
          cabinet.locationInRoom == selectedLocationInRoom.value;

      final matchesAvailability =
          selectedAvailability.value == 'Semua Ketersediaan' ||
          availabilityLabel(cabinet) == selectedAvailability.value;

      return matchesSearch &&
          matchesStatus &&
          matchesCabinet &&
          matchesLocation &&
          matchesAvailability;
    }).toList();
  }

  List<Map<String, dynamic>> get filteredCabinets =>
      filteredCabinetModels.map(_toCabinetMap).toList();

  void searchCabinets(String value) {
    searchQuery.value = value;
  }

  // RINGKASAN UNIT RUANGAN

  int get totalCabinetItems => roomData.totalUnits;

  int get totalAvailable => roomData.readyUnits;

  int get totalBorrowed => roomData.borrowedUnits;

  int get totalMaintenance => roomData.maintenanceUnits;

  double get readinessPercentage {
    if (totalCabinetItems == 0) return 0;

    return totalAvailable / totalCabinetItems;
  }

  double get statusPercentage {
    if (totalCabinetItems == 0) return 0;

    return totalAvailable / totalCabinetItems * 100;
  }

  double availabilityPercentage(Map<String, dynamic> cabinet) {
    final total = cabinet['jumlahBarang'] as int? ?? 0;
    final available = cabinet['jumlahTersedia'] as int? ?? 0;

    if (total == 0) return 0;

    return available / total * 100;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
