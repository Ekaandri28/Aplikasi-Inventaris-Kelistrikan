import 'package:get/get.dart';

class PeminjamController extends GetxController {
  final searchController = ''.obs;
  final expandedPeminjam = <String>{}.obs;
  final selectedFilter = 'Semua'.obs;

  final filters = <String>[
    'Semua',
    'Sedang Dipinjam',
    'Terlambat',
    'Dikembalikan',
  ];

  final peminjamList = <Map<String, dynamic>>[
    {
      'id': '1',
      'inisial': 'AR',
      'nama': 'Ahmad Rifai',
      'identitas': '19850412 201001',
      'pekerjaan': 'Teknisi Listrik Industri',
      'status': 'Sedang Dipinjam',
      'statusLabel': 'Sedang Dipinjam',
      'jumlahAlat': 2,
      'terlambat': 0,
      'dipinjam': 2,
      'warna': 0xFF5969E6,
      'alat': [
        {
          'nama': 'Multimeter Digital Fluke 87V',
          'kode': 'FLK-87V-003',
          'tanggal': 'Batas: 25 Okt, 16:00 (Sisa 4j)',
          'status': 'Sedang Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Tang Ampere Kyoritsu 2002PA',
          'kode': 'KYO-2002-004',
          'tanggal': 'Batas: 25 Okt, 16:00 (Sisa 4j)',
          'status': 'Sedang Dipinjam',
          'jenis': 'aktifMint',
        },
      ],
    },
    {
      'id': '2',
      'inisial': 'DW',
      'nama': 'Dedi Wahyudi',
      'identitas': 'NIM: 2205413009',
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
          'status': 'Sedang Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Tang Ampere Kyoritsu 2002PA',
          'kode': 'KYO-2002-004',
          'tanggal': 'Batas: 26 Okt, 16:00 (Sisa 2 Hari)',
          'status': 'Sedang Dipinjam',
          'jenis': 'aktifMint',
        },
        {
          'nama': 'Digital Storage Oscilloscope Rigol DS1054Z',
          'kode': 'RGL-DS1-003',
          'tanggal': 'Batas: 26 Okt, 16:00 (Sisa 2 Hari)',
          'status': 'Sedang Dipinjam',
          'jenis': 'aktif',
        },
        {
          'nama': 'Sanwa PC7000 Digital Multimet',
          'kode': 'SNW-700-004',
          'tanggal': 'Dikembalikan 23 Okt, 11:15 WIB',
          'status': 'Sudah Kembali',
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
      'status': 'Sudah Kembali',
      'jenis': 'kembali',
    },
    ],
    },
  ].obs;

  List<Map<String, dynamic>> get filteredPeminjam {
    final keyword = searchController.value.toLowerCase();

    return peminjamList.where((peminjam) {
      final nama = peminjam['nama'].toString().toLowerCase();
      final identitas = peminjam['identitas'].toString().toLowerCase();
      final pekerjaan = peminjam['pekerjaan'].toString().toLowerCase();

      final alat = peminjam['alat'] as List<dynamic>;
      final cocokNamaAlat = alat.any((item) {
        final namaAlat = item['nama'].toString().toLowerCase();
        final kodeAlat = item['kode'].toString().toLowerCase();
        return namaAlat.contains(keyword) || kodeAlat.contains(keyword);
      });

      final cocokPencarian = keyword.isEmpty ||
          nama.contains(keyword) ||
          identitas.contains(keyword) ||
          pekerjaan.contains(keyword) ||
          cocokNamaAlat;

      final status = peminjam['status'].toString();

      final cocokFilter = selectedFilter.value == 'Semua' ||
          (selectedFilter.value == 'Sedang Dipinjam' &&
              status == 'Sedang Dipinjam') ||
          (selectedFilter.value == 'Terlambat' &&
              (peminjam['terlambat'] as int) > 0) ||
          (selectedFilter.value == 'Dikembalikan' &&
              status == 'Dikembalikan');

      return cocokPencarian && cocokFilter;
    }).toList();
  }

  void updateSearch(String value) {
    searchController.value = value;
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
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