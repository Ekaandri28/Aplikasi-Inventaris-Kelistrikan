class DetailLemariResponseModel {
  final CabinetModel cabinet;
  final DetailLemariSummaryModel summary;
  final List<DetailLemariItemModel> items;

  const DetailLemariResponseModel({
    required this.cabinet,
    required this.summary,
    required this.items,
  });

  factory DetailLemariResponseModel.fromJson(Map<String, dynamic> json) {
    return DetailLemariResponseModel(
      cabinet: CabinetModel.fromJson(json['cabinet']),
      summary: DetailLemariSummaryModel.fromJson(json['summary']),
      items: (json['items'] as List)
          .map((item) => DetailLemariItemModel.fromJson(item))
          .toList(),
    );
  }
}

class CabinetModel {
  final String cabinetCode;
  final String cabinetName;
  final String locationInRoom;
  final String description;
  final String roomName;

  const CabinetModel({
    required this.cabinetCode,
    required this.cabinetName,
    required this.locationInRoom,
    required this.description,
    required this.roomName,
  });

  factory CabinetModel.fromJson(Map<String, dynamic> json) {
    return CabinetModel(
      cabinetCode: json['cabinet_code'] ?? '-',
      cabinetName: json['cabinet_name'] ?? '-',
      locationInRoom: json['location_in_room'] ?? '-',
      description: json['description'] ?? '-',
      roomName: json['room_name'] ?? '-',
    );
  }
}

class DetailLemariSummaryModel {
  final int totalItemTypes;
  final int totalUnits;
  final int readyUnits;
  final int borrowedUnits;
  final int maintenanceUnits;

  const DetailLemariSummaryModel({
    required this.totalItemTypes,
    required this.totalUnits,
    required this.readyUnits,
    required this.borrowedUnits,
    required this.maintenanceUnits,
  });

  factory DetailLemariSummaryModel.fromJson(Map<String, dynamic> json) {
    return DetailLemariSummaryModel(
      totalItemTypes: json['total_item_types'] ?? 0,
      totalUnits: json['total_units'] ?? 0,
      readyUnits: json['ready_units'] ?? 0,
      borrowedUnits: json['borrowed_units'] ?? 0,
      maintenanceUnits: json['maintenance_units'] ?? 0,
    );
  }
}

class DetailLemariItemModel {
  final String itemCode;
  final String itemName;
  final String description;
  final String brand;
  final String model;
  final String locationInRoom;
  final int totalUnits;
  final int readyUnits;
  final int borrowedUnits;
  final int maintenanceUnits;
  final List<DetailLemariUnitModel> units;

  const DetailLemariItemModel({
    required this.itemCode,
    required this.itemName,
    required this.description,
    required this.brand,
    required this.model,
    required this.locationInRoom,
    required this.totalUnits,
    required this.readyUnits,
    required this.borrowedUnits,
    required this.maintenanceUnits,
    required this.units,
  });

  factory DetailLemariItemModel.fromJson(Map<String, dynamic> json) {
    return DetailLemariItemModel(
      itemCode: json['item_code'] ?? '-',
      itemName: json['item_name'] ?? '-',
      description: json['description'] ?? '-',
      brand: json['brand'] ?? '-',
      model: json['model'] ?? '-',
      locationInRoom: json['location_in_room'] ?? '-',
      totalUnits: json['total_units'] ?? 0,
      readyUnits: json['ready_units'] ?? 0,
      borrowedUnits: json['borrowed_units'] ?? 0,
      maintenanceUnits: json['maintenance_units'] ?? 0,
      units: (json['units'] as List? ?? [])
          .map((unit) => DetailLemariUnitModel.fromJson(unit))
          .toList(),
    );
  }
}

class DetailLemariUnitModel {
  final String idEquipment;
  final String serialNumber;
  final String assetTag;
  final String status;
  final List<Map<String, dynamic>> specifications;
  final Map<String, dynamic>? activeLoan;
  final Map<String, dynamic>? lastLoan;

  const DetailLemariUnitModel({
    required this.idEquipment,
    required this.serialNumber,
    required this.assetTag,
    required this.status,
    required this.specifications,
    this.activeLoan,
    this.lastLoan,
  });

  factory DetailLemariUnitModel.fromJson(Map<String, dynamic> json) {
    return DetailLemariUnitModel(
      idEquipment: json['id_equipment'] ?? '-',
      serialNumber: json['serial_number'] ?? '-',
      assetTag: json['asset_tag'] ?? '-',
      status: json['status'] ?? 'Ready',
      specifications: (json['specifications'] as List? ?? [])
          .map((value) => Map<String, dynamic>.from(value))
          .toList(),
      activeLoan: json['active_loan'] == null
          ? null
          : Map<String, dynamic>.from(json['active_loan']),
      lastLoan: json['last_loan'] == null
          ? null
          : Map<String, dynamic>.from(json['last_loan']),
    );
  }
}
