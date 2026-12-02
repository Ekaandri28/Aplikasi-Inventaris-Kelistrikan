import 'package:get/get.dart';

class PeminjamController extends GetxController {
  final searchController = ''.obs;
  final expandedPeminjam = <String>{}.obs;
  final selectedFilter = 'Semua'.obs;
  final selectedSort = 'Terbaru'.obs;

  final filters = <String>['Semua', 'Dipinjam', 'Terlambat', 'Dikembalikan'];

  final sortFilters = <String>[
    'Terbaru',
    'Terlama',
    'Tenggat Terdekat',
    'Tenggat Terjauh',
  ];

  final peminjamList = <Map<String, dynamic>>[
    {
      'id': '1',
      'inisial': 'AR',
      'nama': 'Ahmad Rifai',
      'identitas': '19850412 201001',
      'pekerjaan': 'Teknisi Listrik Industri',
      'status': 'Dipinjam',
      'statusLabel': 'Dipinjam',
      'jumlahAlat': 2,
      'terlambat': 0,
      'dipinjam': 2,
      'warna': 0xFF5969E6,
      'alat': [
        {
          'nama': 'Multimeter Digital Fluke 87V',
          'kode': 'FLK-87V-003',
          'tanggal': 'Batas: 25 Okt, 16:00 (Sisa 4j)',
          'status': 'Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Tang Ampere Kyoritsu 2002PA',
          'kode': 'KYO-2002-004',
          'tanggal': 'Batas: 25 Okt, 16:00 (Sisa 4j)',
          'status': 'Dipinjam',
          'jenis': 'aktifMint',
        },
      ],
    },
    {
      'id': '2',
      'inisial': 'DW',
      'nama': 'Dedi Wahyudi',
      'identitas': '2205413009',
      'pekerjaan': 'Magang PLN Distribusi',
      'status': 'Terlambat',
      'statusLabel': '1 Terlambat (4 Aktif)',
      'jumlahAlat': 5,
      'terlambat': 1,
      'dipinjam': 3,
      'warna': 0xFFEA580C,
      'alat': [
        {
          'nama': 'Megger DET4TD2 Earth Tester',
          'kode': 'MGR-DET-012',
          'tanggal': 'Batas: 22 Okt, 09:00',
          'status': 'Terlambat (+1 Hari)',
          'jenis': 'terlambat',
        },
        {
          'nama': 'Multimeter Digital Fluke 87V',
          'kode': 'FLK-87V-003',
          'tanggal': 'Batas: 26 Okt, 16:00 (Sisa 2 Hari)',
          'status': 'Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Tang Ampere Kyoritsu 2002PA',
          'kode': 'KYO-2002-004',
          'tanggal': 'Batas: 26 Okt, 16:00 (Sisa 2 Hari)',
          'status': 'Dipinjam',
          'jenis': 'aktifMint',
        },
        {
          'nama': 'Digital Storage Oscilloscope Rigol DS1054Z',
          'kode': 'RGL-DS1-003',
          'tanggal': 'Batas: 26 Okt, 16:00 (Sisa 2 Hari)',
          'status': 'Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Sanwa PC7000 Digital Multimet',
          'kode': 'SNW-700-004',
          'tanggal': 'Dikembalikan 23 Okt, 11:15 WIB',
          'status': 'Dikembalikan',
          'jenis': 'kembali',
        },
      ],
    },
    {
      'id': '3',
      'inisial': 'HK',
      'nama': 'Hendra Kusuma, S.Pd',
      'identitas': '19910904 201903 1',
      'pekerjaan': 'Guru Kejuruan SMK Mitra',
      'status': 'Dikembalikan',
      'statusLabel': 'Dikembalikan',
      'jumlahAlat': 1,
      'terlambat': 0,
      'dipinjam': 0,
      'warna': 0xFF0D9488,
      'alat': [
        {
          'nama': 'Multimeter Digital Fluke 87V',
          'kode': 'FLK-87V-003',
          'tanggal': 'Dikembalikan 23 Okt, 11:15 WIB',
          'status': 'Dikembalikan',
          'jenis': 'kembali',
        },
      ],
    },
  ].obs;

  // Membaca tanggal dari teks tanggal pada rincian alat.
  // Contoh: "Batas: 25 Okt, 16:00" atau "Dikembalikan 23 Okt".
  DateTime? _parseItemDate(Map<String, dynamic> item) {
    final text = item['tanggal']?.toString() ?? '';

    final match = RegExp(
      r'(\d{1,2})\s+(Jan|Feb|Mar|Apr|Mei|Jun|Jul|Agu|Sep|Okt|Nov|Des)',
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

    if (day == null || month == null) return null;

    final now = DateTime.now();
    var date = DateTime(now.year, month, day);

    // Tanggal tanpa tahun dianggap tahun berjalan.
    // Jika tanggal tersebut masih di masa depan, gunakan tahun sebelumnya.
    if (date.isAfter(now.add(const Duration(days: 1)))) {
      date = DateTime(now.year - 1, month, day);
    }

    return date;
  }

  List<DateTime> _datesForPeminjam(Map<String, dynamic> peminjam) {
    final alat = peminjam['alat'] as List<dynamic>? ?? [];

    return alat
        .whereType<Map<String, dynamic>>()
        .map(_parseItemDate)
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

  List<Map<String, dynamic>> get filteredPeminjam {
    final keyword = searchController.value.toLowerCase();

    final result = peminjamList.where((peminjam) {
      final nama = peminjam['nama'].toString().toLowerCase();
      final identitas = peminjam['identitas'].toString().toLowerCase();
      final pekerjaan = peminjam['pekerjaan'].toString().toLowerCase();

      final alat = peminjam['alat'] as List<dynamic>;
      final cocokNamaAlat = alat.any((item) {
        final namaAlat = item['nama'].toString().toLowerCase();
        final kodeAlat = item['kode'].toString().toLowerCase();

        return namaAlat.contains(keyword) || kodeAlat.contains(keyword);
      });

      final cocokPencarian =
          keyword.isEmpty ||
          nama.contains(keyword) ||
          identitas.contains(keyword) ||
          pekerjaan.contains(keyword) ||
          cocokNamaAlat;

      final status = peminjam['status'].toString();

      final cocokStatus =
          selectedFilter.value == 'Semua' ||
          (selectedFilter.value == 'Dipinjam' && status == 'Dipinjam') ||
          (selectedFilter.value == 'Terlambat' &&
              (peminjam['terlambat'] as int) > 0) ||
          (selectedFilter.value == 'Dikembalikan' && status == 'Dikembalikan');

      return cocokPencarian && cocokStatus;
    }).toList();

    switch (selectedSort.value) {
      case 'Terbaru':
        result.sort((a, b) {
          final dateA = _latestDate(a);
          final dateB = _latestDate(b);

          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateB.compareTo(dateA);
        });
        break;

      case 'Terlama':
        result.sort((a, b) {
          final dateA = _earliestDate(a);
          final dateB = _earliestDate(b);

          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateA.compareTo(dateB);
        });
        break;

      case 'Tenggat Terdekat':
        result.sort((a, b) {
          final dateA = _earliestDate(a);
          final dateB = _earliestDate(b);

          if (dateA == null) return 1;
          if (dateB == null) return -1;
          return dateA.compareTo(dateB);
        });
        break;

      case 'Tenggat Terjauh':
        result.sort((a, b) {
          final dateA = _latestDate(a);
          final dateB = _latestDate(b);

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
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  void applyFilters({required String status, required String sort}) {
    selectedFilter.value = status;
    selectedSort.value = sort;
  }

  void resetFilters() {
    selectedFilter.value = 'Semua';
    selectedSort.value = 'Terbaru';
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
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void kirimPeringatan(String nama) {
    Get.snackbar(
      'Peringatan',
      'Peringatan untuk $nama akan diproses.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
