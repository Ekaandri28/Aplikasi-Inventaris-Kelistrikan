import 'package:get/get.dart';

class DetailLemariController extends GetxController {
  final RxSet<String> expandedItems = <String>{}.obs;
  final RxSet<String> expandedUnits = <String>{}.obs;

  final RxString selectedSection = 'Lihat Alat'.obs;
  final RxString selectedHistoryFilter = 'Semua'.obs;

  late final Map<String, dynamic> cabinet;
  String? selectedNamaBarang;

  // =========================
  // NAVIGASI SECTION
  // =========================

  void changeSection(String section) {
    selectedSection.value = section;
  }

  void changeHistoryFilter(String filter) {
    selectedHistoryFilter.value = filter;
  }

  // =========================
  // ACCORDION
  // =========================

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

  // =========================
  // DATA SPESIFIKASI
  // =========================

  List<Map<String, dynamic>> _flukeSpecifications() => [
    {
      'type': 'security',
      'label': 'Rating Keamanan',
      'value': 'CAT IV 600V',
      'secondary': 'CAT III 1000V',
    },
    {
      'type': 'accuracy',
      'label': 'Akurasi Dasar',
      'value': '0.05% DC',
      'secondary': '4-1/2 Digit (20.000 count)',
    },
    {
      'type': 'features',
      'label': 'Spesifikasi & Fitur Utama',
      'features': [
        'Low-pass filter motor drives (VFD)',
        'Min/Max/Avg recording & Fast Peak Capture (250 µs)',
        'Built-in Thermometer (-200°C s/d 1090°C)',
        'Dual display resolution 4-1/2 digit (20.000 count)',
      ],
    },
  ];

  List<Map<String, String>> _kyoritsuSpecifications() => [
    {'label': 'Tipe', 'value': 'Digital Clamp Meter'},
    {'label': 'Rating Keamanan', 'value': 'CAT IV 600V / CAT III 1000V'},
    {'label': 'Arus AC', 'value': '2000 A'},
    {'label': 'Tegangan AC', 'value': '750 V'},
    {'label': 'Tegangan DC', 'value': '1000 V'},
    {'label': 'Diameter Rahang', 'value': '55 mm'},
  ];

  List<Map<String, String>> _testerSpecifications() => [
    {'label': 'Tipe', 'value': 'Non-Contact Voltage Tester'},
    {'label': 'Deteksi Tegangan', 'value': '90–1000 V AC'},
    {'label': 'Frekuensi', 'value': '50/60 Hz'},
  ];

  // =========================
  // PEMBUAT DATA UNIT
  // =========================

  Map<String, dynamic> _createUnit({
    required int unit,
    required String status,
    required String equipmentCode,
    required String serialNumber,
    required String assetId,
    required String merek,
    required String model,
    required List<Map<String, dynamic>> spesifikasi,
    Map<String, dynamic>? activeLoan,
    Map<String, dynamic>? lastLoan,
  }) {
    return {
      'unit': unit,
      'status': status,
      'equipmentCode': equipmentCode,
      'serialNumber': serialNumber,
      'assetId': assetId,
      'merek': merek,
      'model': model,
      'spesifikasi': spesifikasi,
      'activeLoan': activeLoan,
      'lastLoan': lastLoan,
    };
  }

  // =========================
  // DATA UNIT FISIK
  // =========================

  final Map<String, List<Map<String, dynamic>>> _unitData = {};

  List<Map<String, dynamic>> getUnits(String kodeBarang) {
    final units = _unitData[kodeBarang] ?? [];

    return units.map((unit) => {...unit, 'kodeBarang': kodeBarang}).toList();
  }

  void _initializeUnits() {
    final flukeSpecs = _flukeSpecifications();

    _unitData['FLK-87V'] = [
      _createUnit(
        unit: 1,
        status: 'Ready',
        equipmentCode: 'FLK-87V-001',
        serialNumber: 'SN-FLK-87V-001',
        assetId: 'BBPPMPV-2023-0211',
        merek: 'Fluke',
        model: '87V',
        spesifikasi: flukeSpecs,
        lastLoan: {
          'namaPeminjam': 'Dedi Wahyudi',
          'jabatan': 'Magang PLN',
          'waktuPinjam': '21 Okt 2024, 14:00 WIB',
          'waktuKembali': '22 Okt 2024, 10:15 WIB',
          'penerima': 'Dedi Supriadi, S.T.',
        },
      ),
      _createUnit(
        unit: 2,
        status: 'Ready',
        equipmentCode: 'FLK-87V-002',
        serialNumber: 'SN-FLK-87V-002',
        assetId: 'BBPPMPV-2023-0212',
        merek: 'Fluke',
        model: '87V',
        spesifikasi: flukeSpecs,
        lastLoan: {
          'namaPeminjam': 'Andi Pratama',
          'jabatan': 'Instruktur Elektronika',
          'waktuPinjam': '18 Okt 2024, 09:00 WIB',
          'waktuKembali': '18 Okt 2024, 15:30 WIB',
          'penerima': 'Petugas Inventaris',
        },
      ),
      _createUnit(
        unit: 3,
        status: 'Dipinjam',
        equipmentCode: 'FLK-87V-003',
        serialNumber: 'SN-FLK-87V-003',
        assetId: 'BBPPMPV-2023-0210',
        merek: 'Fluke',
        model: '87V',
        spesifikasi: flukeSpecs,
        activeLoan: {
          'namaPeminjam': 'Ahmad Rifai',
          'jabatan': 'Teknisi Listrik Industri',
          'waktuPinjam': '24 Okt 2024, 08:30 WIB',
          'tenggatPengembalian': '25 Okt 2024, 16:00 WIB',
        },
      ),
      _createUnit(
        unit: 4,
        status: 'Ready',
        equipmentCode: 'FLK-87V-004',
        serialNumber: 'SN-FLK-87V-004',
        assetId: 'BBPPMPV-2023-0214',
        merek: 'Fluke',
        model: '87V',
        spesifikasi: flukeSpecs,
        lastLoan: {
          'namaPeminjam': 'Rizky Maulana',
          'jabatan': 'Teknisi Laboratorium',
          'waktuPinjam': '10 Okt 2024, 08:30 WIB',
          'waktuKembali': '10 Okt 2024, 14:00 WIB',
          'penerima': 'Petugas Inventaris',
        },
      ),
      _createUnit(
        unit: 5,
        status: 'Ready',
        equipmentCode: 'FLK-87V-005',
        serialNumber: 'SN-FLK-87V-005',
        assetId: 'BBPPMPV-2023-0215',
        merek: 'Fluke',
        model: '87V',
        spesifikasi: flukeSpecs,
        lastLoan: {
          'namaPeminjam': 'Budi Santoso',
          'jabatan': 'Teknisi Listrik',
          'waktuPinjam': '15 Okt 2024, 08:00 WIB',
          'waktuKembali': '15 Okt 2024, 16:00 WIB',
          'penerima': 'Petugas Inventaris',
        },
      ),
    ];

    final kyoritsuSpecs = _kyoritsuSpecifications();

    _unitData['KYR-2002PA'] = [
      for (int i = 1; i <= 4; i++)
        _createUnit(
          unit: i,
          status: i == 4 ? 'Dipinjam' : 'Ready',
          equipmentCode: 'KYR-2002PA-${i.toString().padLeft(3, '0')}',
          serialNumber: 'SN-KYR-2002-${i.toString().padLeft(3, '0')}',
          assetId: 'BBPPMPV-2023-02${20 + i}',
          merek: 'Kyoritsu',
          model: '2002PA',
          spesifikasi: kyoritsuSpecs,
          activeLoan: i == 4
              ? {
                  'namaPeminjam': 'Bambang Setiawan',
                  'jabatan': 'Instruktur Elektronika',
                  'waktuPinjam': '24 Okt 2024, 09:00 WIB',
                  'tenggatPengembalian': '25 Okt 2024, 16:00 WIB',
                }
              : null,
          lastLoan: i != 4
              ? {
                  'namaPeminjam': 'Petugas Laboratorium',
                  'jabatan': 'Teknisi',
                  'waktuPinjam': '20 Okt 2024, 08:00 WIB',
                  'waktuKembali': '20 Okt 2024, 15:00 WIB',
                  'penerima': 'Petugas Inventaris',
                }
              : null,
        ),
    ];

    final testerSpecs = _testerSpecifications();

    _unitData['FLK-1AC-II'] = [
      for (int i = 1; i <= 2; i++)
        _createUnit(
          unit: i,
          status: 'Ready',
          equipmentCode: 'FLK-1AC-II-${i.toString().padLeft(3, '0')}',
          serialNumber: 'SN-FLK-1AC-${i.toString().padLeft(3, '0')}',
          assetId: 'BBPPMPV-2023-03${i.toString().padLeft(2, '0')}',
          merek: 'Fluke',
          model: '1AC-II',
          spesifikasi: testerSpecs,
          lastLoan: {
            'namaPeminjam': 'Teknisi Laboratorium',
            'jabatan': 'Teknisi',
            'waktuPinjam': '19 Okt 2024, 08:00 WIB',
            'waktuKembali': '19 Okt 2024, 12:00 WIB',
            'penerima': 'Petugas Inventaris',
          },
        ),
    ];
  }

  // =========================
  // DATA KELOMPOK BARANG
  // =========================

  List<Map<String, dynamic>> get items {
    final groups = [
      {
        'kodeBarang': 'FLK-87V',
        'namaBarang': 'Fluke 87V Industrial True-RMS Multimeter',
        'deskripsi': 'Alat Ukur Presisi Digital',
        'rak': 'Rak Utama (Kiri)',
        'merek': 'Fluke',
        'model': '87V',
        'kodeKelompok': 'SN-FLK-87V-001',
      },
      {
        'kodeBarang': 'KYR-2002PA',
        'namaBarang': 'Kyoritsu Clamp Meter 2002PA',
        'deskripsi': 'Tang Ampere Digital High-Precision',
        'rak': 'Rak A2',
        'merek': 'Kyoritsu',
        'model': '2002PA',
        'kodeKelompok': 'SN-KYR-2002PA-001',
      },
      {
        'kodeBarang': 'FLK-1AC-II',
        'namaBarang': 'Voltage Tester Fluke 1AC-II',
        'deskripsi': 'Detektor Tegangan AC Non-Kontak',
        'rak': 'Rak A3',
        'merek': 'Fluke',
        'model': '1AC-II',
        'kodeKelompok': 'SN-FLK-1AC-II-001',
      },
    ];

    return groups.map((group) {
      final units = getUnits(group['kodeBarang'] as String);
      final ready = units.where((u) => u['status'] == 'Ready').length;
      final borrowed = units.where((u) => u['status'] == 'Dipinjam').length;
      final maintenance = units
          .where((u) => u['status'] == 'Maintenance')
          .length;

      return {
        ...group,
        'ready': ready,
        'dipinjam': borrowed,
        'maintenance': maintenance,
        'total': units.length,

        // Alias sementara agar view lama tetap dapat dianalisis.
        'siapPakai': ready,
        'rusak': maintenance,
      };
    }).toList();
  }

  // =========================
  // PENCARIAN BARANG OTOMATIS
  // =========================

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

  // =========================
  // RINGKASAN STATUS
  // =========================

  int get totalJenisBarang => visibleItems.length;

  int get totalReady =>
      visibleItems.fold<int>(0, (sum, item) => sum + (item['ready'] as int));

  int get totalDipinjam =>
      visibleItems.fold<int>(0, (sum, item) => sum + (item['dipinjam'] as int));

  int get totalMaintenance => visibleItems.fold<int>(
    0,
    (sum, item) => sum + (item['maintenance'] as int),
  );

  int get totalUnits => totalReady + totalDipinjam + totalMaintenance;

  // Kompatibilitas sementara dengan view lama.
  int get totalSiapPakai => totalReady;
  int get totalRusak => totalMaintenance;

  int totalItemUnits(Map<String, dynamic> item) => item['total'] as int? ?? 0;

  // =========================
  // HISTORY
  // =========================

  List<Map<String, dynamic>> get allHistoryUnits {
    final result = <Map<String, dynamic>>[];

    for (final item in visibleItems) {
      result.addAll(getUnits(item['kodeBarang'] as String));
    }

    return result;
  }

  List<Map<String, dynamic>> get filteredHistoryUnits {
    final filter = selectedHistoryFilter.value;

    if (filter == 'Semua') {
      return allHistoryUnits;
    }

    return allHistoryUnits.where((unit) => unit['status'] == filter).toList();
  }

  @override
  void onInit() {
    super.onInit();

    _initializeUnits();

    final arguments = Get.arguments;
    final args = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};

    selectedNamaBarang = args['selectedNamaBarang']?.toString();

    args.remove('selectedNamaBarang');

    cabinet = args.isNotEmpty
        ? args
        : <String, dynamic>{
            'kodeLemari': '-',
            'namaLemari': 'Lemari',
            'lokasiRak': '-',
            'namaRuangan': '-',
          };
  }
}
