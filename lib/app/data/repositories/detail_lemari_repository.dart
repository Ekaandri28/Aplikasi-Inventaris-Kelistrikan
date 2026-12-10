import '../models/detail_lemari/detail_lemari_model.dart';
import '../providers/dummy/barang_data_dummy.dart';

class DetailLemariRepository {
  DetailLemariResponseModel getDetailLemariData({
    required String roomName,
    required String cabinetName,
  }) {
    // Barang menjadi satu-satunya sumber data unit dan status.
    final barangData = BarangMockProvider.barangData;

    final cabinetItems = barangData.data.where((item) {
      return item.roomName == roomName && item.cabinetName == cabinetName;
    }).toList();

    final allUnits = cabinetItems.expand((item) => item.units).toList();

    final itemDetailsByEquipment = {
      for (final item in barangData.items) item.idEquipment: item,
    };

    final readyUnits = allUnits.where((unit) => unit.status == 'Ready').length;
    final borrowedUnits = allUnits
        .where((unit) => unit.status == 'Dipinjam')
        .length;
    final maintenanceUnits = allUnits
        .where((unit) => unit.status == 'Maintenance')
        .length;

    final firstItem = cabinetItems.isEmpty ? null : cabinetItems.first;

    final response = <String, dynamic>{
      'cabinet': {
        'cabinet_code': '',
        'cabinet_name': cabinetName,
        'location_in_room': firstItem?.locationInRoom ?? '',
        'description': '',
        'room_name': roomName,
      },
      'summary': {
        'total_item_types': cabinetItems.length,
        'total_units': allUnits.length,
        'ready_units': readyUnits,
        'borrowed_units': borrowedUnits,
        'maintenance_units': maintenanceUnits,
      },
      'items': cabinetItems.map((item) {
        final units = item.units;

        final itemReady = units.where((unit) => unit.status == 'Ready').length;
        final itemBorrowed = units
            .where((unit) => unit.status == 'Dipinjam')
            .length;
        final itemMaintenance = units
            .where((unit) => unit.status == 'Maintenance')
            .length;

        return {
          'item_code': item.itemCode,
          'item_name': item.itemName,
          'description': '',
          'brand': item.brand,
          'model': item.model,
          'location_in_room': item.locationInRoom,
          'total_units': units.length,
          'ready_units': itemReady,
          'borrowed_units': itemBorrowed,
          'maintenance_units': itemMaintenance,
          'units': units.map((unit) {
            final itemDetail = itemDetailsByEquipment[unit.idEquipment];

            return {
              'id_equipment': unit.idEquipment,
              'serial_number': unit.serialNumber,
              'asset_tag': unit.assetTag,
              'status': unit.status,
              'specifications':
                  itemDetail?.specifications
                      .map(
                        (specification) => {
                          'label': specification.label,
                          'value': specification.value,
                        },
                      )
                      .toList() ??
                  [],
              'active_loan': itemDetail?.activeLoan,
              'last_loan': null,
            };
          }).toList(),
        };
      }).toList(),
    };

    return DetailLemariResponseModel.fromJson(response);
  }
}
