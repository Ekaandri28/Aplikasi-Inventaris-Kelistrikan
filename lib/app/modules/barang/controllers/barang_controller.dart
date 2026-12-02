import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BarangData {
  final String kodeBarang;
  final String namaBarang;
  final String status;
  final String? ruangan;
  final String? lemari;
  final String? rak;
  final List<Map<String, String>> spesifikasi;
  final String? namaPeminjam;
  final String? jabatanPeminjam;
  final String? inisialPeminjam;
  final String? batasPengembalian;

  const BarangData({
    required this.kodeBarang,
    required this.namaBarang,
    required this.status,
    this.ruangan,
    this.lemari,
    this.rak,
    this.spesifikasi = const [],
    this.namaPeminjam,
    this.jabatanPeminjam,
    this.inisialPeminjam,
    this.batasPengembalian,
  });
}

class BarangController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;
  final RxString selectedRoom = 'Semua Ruangan'.obs;
  final RxString selectedStatus = 'Semua Status'.obs;

  final List<String> roomFilters = const [
    'Semua Ruangan',
    'Lab Pengukuran Listrik',
    'Lab Instalasi Tenaga Listrik',
    'Lab Otomasi & Kontrol (PLC)',
    'Lab Elektronika Daya',
    'Bengkel Mesin Listrik',
  ];

  final List<Map<String, String>> statusFilters = const [
    {'label': 'Semua Status', 'value': 'Semua Status'},
    {'label': 'Ready', 'value': 'READY'},
    {'label': 'Dipinjam', 'value': 'DIPINJAM'},
    {'label': 'Maintenance', 'value': 'MAINTENANCE'},
  ];

  final List<BarangData> items = const [
    BarangData(
      kodeBarang: 'FLK-87V-001',
      namaBarang: 'Fluke 87V Industrial Multimeter',
      status: 'READY',
      ruangan: 'Lab Elektronika Daya',
      lemari: 'Lemari A1',
      rak: 'Rak 1 (Atas)',
      spesifikasi: [
        {'label': 'Tipe & Fitur:', 'value': 'Digital Multimeter, True-RMS'},
        {
          'label': 'Rating Keselamatan:',
          'value': 'CAT IV 600V / CAT III 1000V',
        },
        {
          'label': 'Akurasi & Resolusi:',
          'value': '0.05% DC • 4-1/2 Digit (20.000 cacah)',
        },
      ],
    ),
    BarangData(
      kodeBarang: 'KYO-2002-002',
      namaBarang: 'Kyoritsu Clamp Meter',
      status: 'DIPINJAM',
      ruangan: 'Lab Pengukuran Listrik (Gedung B Lt. 1)',
      lemari: 'Lemari 01 (CAB-LAB1-01)',
      rak: 'Rak 2 (Tengah)',
      spesifikasi: [
        {'label': 'Tipe & Fitur:', 'value': 'Tang Ampere Digital, True-RMS'},
        {
          'label': 'Rating Keselamatan:',
          'value': 'CAT IV 600V / CAT III 1000V',
        },
        {'label': 'Rentang Arus AC:', 'value': '2000A AC • Jaw Ø55mm'},
      ],
      namaPeminjam: 'Ahmad Rifai',
      jabatanPeminjam: 'Teknisi Listrik Maintenance',
      inisialPeminjam: 'AR',
      batasPengembalian: '26 Okt 2024, 16:00 WIB',
    ),
    BarangData(
      kodeBarang: 'MGR-MIT-008',
      namaBarang: 'Megger MIT420/2 Tester',
      status: 'DIPINJAM',
      ruangan: 'Lab Instalasi Tenaga Listrik',
      lemari: 'Lemari B1',
      rak: 'Rak 2 (Tengah)',
      spesifikasi: [
        {'label': 'Tipe & Fitur:', 'value': 'Insulation Tester'},
        {'label': 'Rentang Pengukuran:', 'value': '50V - 1000V'},
      ],
      namaPeminjam: 'Bambang Setiawan',
      jabatanPeminjam: 'Instruktur Elektronika',
      inisialPeminjam: 'BS',
      batasPengembalian: '28 Okt 2024, 16:00 WIB',
    ),
    BarangData(
      kodeBarang: 'FLK-1AC-004',
      namaBarang: 'Voltage Tester Fluke 1AC-II',
      status: 'MAINTENANCE',
      ruangan: 'Lab Elektronika Daya',
      lemari: 'Lemari A2',
      rak: 'Rak 1 (Atas)',
      spesifikasi: [
        {'label': 'Tipe & Fitur:', 'value': 'Non-Contact Voltage Tester'},
        {'label': 'Rentang Tegangan:', 'value': '90V - 1000V AC'},
      ],
    ),
  ];

  List<BarangData> get filteredItems {
    final query = searchQuery.value.trim().toLowerCase();
    final room = selectedRoom.value;
    final status = selectedStatus.value;

    return items.where((item) {
      final searchableText = [
        item.kodeBarang,
        item.namaBarang,
        item.status,
        item.ruangan ?? '',
        item.lemari ?? '',
        item.rak ?? '',
      ].join(' ').toLowerCase();

      final matchesSearch = query.isEmpty || searchableText.contains(query);
      final itemRoom = (item.ruangan ?? '').trim().toLowerCase();
      final selectedRoomName = room.trim().toLowerCase();

      // Cocokkan nama utama ruangan meskipun data memiliki
      // tambahan keterangan gedung atau lantai.
      final matchesRoom =
          room == 'Semua Ruangan' ||
          itemRoom == selectedRoomName ||
          itemRoom.startsWith('$selectedRoomName (');
      final matchesStatus = status == 'Semua Status' || item.status == status;

      return matchesSearch && matchesRoom && matchesStatus;
    }).toList();
  }

  int get totalFilteredItems => filteredItems.length;

  void searchBarang(String value) {
    searchQuery.value = value;
  }

  void changeRoomFilter(String value) {
    selectedRoom.value = value;
  }

  void changeStatusFilter(String value) {
    selectedStatus.value = value;
  }

  void resetFilters() {
    searchController.clear();
    searchQuery.value = '';
    selectedRoom.value = 'Semua Ruangan';
    selectedStatus.value = 'Semua Status';
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
