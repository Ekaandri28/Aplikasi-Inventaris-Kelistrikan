import '../barang/barang_model.dart';

/// Model hasil pengelompokan data Barang untuk satu ruangan.
/// Bukan kontrak JSON baru; data unit tetap menggunakan model Barang.
class IsiRuanganModel {
  final String roomName;
  final List<IsiRuanganCabinetModel> cabinets;

  const IsiRuanganModel({required this.roomName, required this.cabinets});

  List<BarangUnitModel> get units => [
    for (final cabinet in cabinets)
      for (final item in cabinet.items) ...item.units,
  ];

  int get totalUnits => units.length;

  int get readyUnits => units.where((unit) => unit.status == 'Ready').length;

  int get borrowedUnits =>
      units.where((unit) => unit.status == 'Dipinjam').length;

  int get maintenanceUnits =>
      units.where((unit) => unit.status == 'Maintenance').length;
}

/// Satu lemari dapat berisi satu atau lebih kelompok barang.
class IsiRuanganCabinetModel {
  final String cabinetName;
  final String locationInRoom;
  final List<BarangModel> items;

  const IsiRuanganCabinetModel({
    required this.cabinetName,
    required this.locationInRoom,
    required this.items,
  });

  List<BarangUnitModel> get units => [for (final item in items) ...item.units];

  int get totalUnits => units.length;

  int get readyUnits => units.where((unit) => unit.status == 'Ready').length;

  int get borrowedUnits =>
      units.where((unit) => unit.status == 'Dipinjam').length;

  int get maintenanceUnits =>
      units.where((unit) => unit.status == 'Maintenance').length;

  String get status {
    if (maintenanceUnits > 0) return 'Maintenance';
    if (borrowedUnits > 0) return 'Dipinjam';
    return 'Ready';
  }
}
