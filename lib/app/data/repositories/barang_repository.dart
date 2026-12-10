import '../models/barang/barang_model.dart';
import '../providers/dummy/barang_data_dummy.dart';

class BarangRepository {
  // DATA DUMMY HALAMAN BARANG

  BarangResponseModel getBarangData() {
    return BarangMockProvider.barangData;
  }

  BarangSummaryModel getSummary() {
    return getBarangData().summary;
  }

  BarangFilterOptionsModel getFilterOptions() {
    return getBarangData().filterOptions;
  }

  BarangSearchModel getSearchConfig() {
    return getBarangData().search;
  }

  List<BarangModel> getBarangList() {
    return getBarangData().data;
  }

  List<BarangItemModel> getBarangItems() {
    return getBarangData().items;
  }

  // DATA SEMENTARA UNTUK PENGUJIAN SCAN QR.
  // Nilai kodeBarang harus sama persis dengan isi QR Code.

  final Map<String, Map<String, dynamic>> _mockBarang = {
    'FLK-87V-001': {
      'kodeBarang': 'FLK-87V-001',
      'namaBarang': 'Fluke 87V Industrial Multimeter',
      'idBarang': 'BBPPMPV-2023-0101',
      'status': 'READY',
      'gedung': 'Gedung Laboratorium',
      'ruangan': 'Lab Elektronika Dasar',
      'lantai': 'Lantai 1',
      'lemari': 'Lemari A1',
      'rak': 'Rak 1 (Atas)',
      'spesifikasi': [
        {'label': 'Jenis', 'value': 'Digital Multimeter'},
        {'label': 'Rating tegangan', 'value': '1000V AC/DC'},
        {'label': 'Kondisi', 'value': 'Baik'},
      ],
    },
  };

  Future<Map<String, dynamic>?> cariBarang(String kodeBarang) async {
    final kode = kodeBarang.trim();

    if (kode.isEmpty) {
      return null;
    }

    await Future.delayed(const Duration(milliseconds: 300));

    final barang = _mockBarang[kode];

    if (barang == null) {
      return null;
    }

    return Map<String, dynamic>.from(barang);
  }
}
