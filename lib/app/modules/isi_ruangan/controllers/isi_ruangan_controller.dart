import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IsiRuanganController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;

  // Filter status lemari yang sedang diterapkan.
  final RxString selectedStatus = 'Semua Status'.obs;

  // Pilihan sementara di bottom sheet.
  final RxString draftStatus = 'Semua Status'.obs;

  late final Map<String, dynamic> room;

  final List<Map<String, dynamic>> cabinets = [
    {
      'kodeLemari': 'CAB-LAB1-01',
      'namaLemari': 'Lemari 01: Multimeter & Tester',
      'lokasiRak': 'Rak A (Sisi Kiri Lab, Posisi 1)',
      'jumlahBarang': 12,
      'jumlahTersedia': 11,
      'jumlahDipinjam': 1,
      'jumlahPerawatan': 0,
      'status': 'Ready',
      'labelAksi': 'Buka Lemari (1 Alat)',
    },
    {
      'kodeLemari': 'CAB-LAB1-02',
      'namaLemari': 'Lemari 02: Oscilloscope & Probe',
      'lokasiRak': 'Rak A (Sisi Kiri Lab, Posisi 2)',
      'jumlahBarang': 8,
      'jumlahTersedia': 7,
      'jumlahDipinjam': 1,
      'jumlahPerawatan': 0,
      'status': 'Dipinjam',
      'labelAksi': 'Buka Lemari (7 Alat)',
    },
    {
      'kodeLemari': 'CAB-LAB1-03',
      'namaLemari': 'Lemari 03: Power Supply',
      'lokasiRak': 'Rak B (Sisi Tengah Lab, Posisi 1)',
      'jumlahBarang': 10,
      'jumlahTersedia': 10,
      'jumlahDipinjam': 0,
      'jumlahPerawatan': 0,
      'status': 'Ready',
      'labelAksi': 'Buka Lemari (10 Alat)',
    },
    {
      'kodeLemari': 'CAB-LAB1-04',
      'namaLemari': 'Lemari 04: Function Generator',
      'lokasiRak': 'Rak B (Sisi Tengah Lab, Posisi 2)',
      'jumlahBarang': 8,
      'jumlahTersedia': 6,
      'jumlahDipinjam': 2,
      'jumlahPerawatan': 0,
      'status': 'Dipinjam',
      'labelAksi': 'Buka Lemari (6 Alat)',
    },
    {
      'kodeLemari': 'CAB-LAB1-05',
      'namaLemari': 'Lemari 05: Insulation & Ground',
      'lokasiRak': 'Rak C (Belakang Lab, Posisi 1)',
      'jumlahBarang': 2,
      'jumlahTersedia': 0,
      'jumlahDipinjam': 0,
      'jumlahPerawatan': 2,
      'status': 'Maintenance',
      'labelAksi': 'Buka Lemari (2 Alat)',
    },
  ];

  static const List<String> statusOptions = [
    'Semua Status',
    'Ready',
    'Dipinjam',
    'Maintenance',
  ];

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;

    room = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{
            'kodeRuangan': 'KODE RUANGAN',
            'namaRuangan': 'Ruangan',
            'deskripsi': '',
            'status': 'Belum diketahui',
            'picNama': '-',
            'picId': '-',
          };
  }

  // MEMULAI EDIT FILTER

  void beginFilterEditing() {
    draftStatus.value = selectedStatus.value;
  }

  // MENERAPKAN FILTER

  void applyFilters() {
    selectedStatus.value = draftStatus.value;
  }

  // RESET FILTER

  void resetFilters() {
    draftStatus.value = 'Semua Status';
    selectedStatus.value = 'Semua Status';

    searchController.clear();
    searchQuery.value = '';
  }

  // JUMLAH FILTER AKTIF

  int get activeFilterCount {
    return selectedStatus.value == 'Semua Status' ? 0 : 1;
  }

  bool get hasActiveFilters => activeFilterCount > 0;

  // PERSENTASE KETERSEDIAAN LEMARI

  double availabilityPercentage(Map<String, dynamic> cabinet) {
    final total = cabinet['jumlahBarang'] as int? ?? 0;
    final available = cabinet['jumlahTersedia'] as int? ?? 0;

    if (total <= 0) return 0;

    return (available / total) * 100;
  }

  // DAFTAR LEMARI SETELAH FILTER STATUS

  List<Map<String, dynamic>> get filteredCabinets {
    final query = searchQuery.value.toLowerCase().trim();

    return cabinets.where((cabinet) {
      final matchesSearch =
          query.isEmpty ||
          cabinet['kodeLemari'].toString().toLowerCase().contains(query) ||
          cabinet['namaLemari'].toString().toLowerCase().contains(query) ||
          cabinet['lokasiRak'].toString().toLowerCase().contains(query);

      final matchesStatus =
          selectedStatus.value == 'Semua Status' ||
          cabinet['status'] == selectedStatus.value;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  void searchCabinets(String value) {
    searchQuery.value = value;
  }

  // RINGKASAN JUMLAH ALAT

  int get totalCabinetItems {
    return cabinets.fold<int>(
      0,
      (sum, cabinet) => sum + (cabinet['jumlahBarang'] as int),
    );
  }

  int get totalAvailable {
    return cabinets.fold<int>(
      0,
      (sum, cabinet) => sum + (cabinet['jumlahTersedia'] as int),
    );
  }

  int get totalBorrowed {
    return cabinets.fold<int>(
      0,
      (sum, cabinet) => sum + (cabinet['jumlahDipinjam'] as int),
    );
  }

  int get totalMaintenance {
    return cabinets.fold<int>(
      0,
      (sum, cabinet) => sum + (cabinet['jumlahPerawatan'] as int),
    );
  }

  double get readinessPercentage {
    if (totalCabinetItems == 0) return 0;

    return totalAvailable / totalCabinetItems;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
