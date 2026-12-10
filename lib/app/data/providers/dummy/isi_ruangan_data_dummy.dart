import '../../models/barang/barang_model.dart';
import '../../models/isi_ruangan/isi_ruangan_model.dart';
import 'barang_data_dummy.dart';

class IsiRuanganMockProvider {
  /// Mengambil data satu ruangan dari sumber utama Barang.
  ///
  /// Data dikelompokkan berdasarkan cabinet_name.
  /// Jumlah dan status unit dibaca langsung dari BarangUnitModel.
  static IsiRuanganModel getByRoomName(String roomName) {
    final barangData = BarangMockProvider.barangData;

    final roomItems = barangData.data
        .where((item) => item.roomName == roomName)
        .toList();

    final groupedItems = <String, List<BarangModel>>{};

    for (final item in roomItems) {
      groupedItems.putIfAbsent(item.cabinetName, () => []).add(item);
    }

    final cabinets = groupedItems.entries.map((entry) {
      final items = entry.value;

      return IsiRuanganCabinetModel(
        cabinetName: entry.key,
        locationInRoom: items.first.locationInRoom,
        items: items,
      );
    }).toList();

    return IsiRuanganModel(roomName: roomName, cabinets: cabinets);
  }
}
