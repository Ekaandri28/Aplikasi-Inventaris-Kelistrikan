// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barang_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BarangResponseModel _$BarangResponseModelFromJson(
  Map<String, dynamic> json,
) => _BarangResponseModel(
  summary: BarangSummaryModel.fromJson(json['summary'] as Map<String, dynamic>),
  filterOptions: BarangFilterOptionsModel.fromJson(
    json['filter_options'] as Map<String, dynamic>,
  ),
  search: BarangSearchModel.fromJson(json['search'] as Map<String, dynamic>),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => BarangModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => BarangItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$BarangResponseModelToJson(
  _BarangResponseModel instance,
) => <String, dynamic>{
  'summary': instance.summary,
  'filter_options': instance.filterOptions,
  'search': instance.search,
  'data': instance.data,
  'items': instance.items,
};

_BarangSummaryModel _$BarangSummaryModelFromJson(Map<String, dynamic> json) =>
    _BarangSummaryModel(
      totalUnits: (json['total_units'] as num).toInt(),
      readyUnits: (json['ready_units'] as num).toInt(),
      borrowedUnits: (json['borrowed_units'] as num).toInt(),
      maintenanceUnits: (json['maintenance_units'] as num).toInt(),
    );

Map<String, dynamic> _$BarangSummaryModelToJson(_BarangSummaryModel instance) =>
    <String, dynamic>{
      'total_units': instance.totalUnits,
      'ready_units': instance.readyUnits,
      'borrowed_units': instance.borrowedUnits,
      'maintenance_units': instance.maintenanceUnits,
    };

_BarangFilterOptionsModel _$BarangFilterOptionsModelFromJson(
  Map<String, dynamic> json,
) => _BarangFilterOptionsModel(
  status: (json['status'] as List<dynamic>)
      .map((e) => BarangFilterOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  roomName: (json['room_name'] as List<dynamic>)
      .map((e) => BarangFilterOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BarangFilterOptionsModelToJson(
  _BarangFilterOptionsModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'room_name': instance.roomName,
};

_BarangFilterOptionModel _$BarangFilterOptionModelFromJson(
  Map<String, dynamic> json,
) => _BarangFilterOptionModel(
  label: json['label'] as String,
  value: json['value'] as String?,
);

Map<String, dynamic> _$BarangFilterOptionModelToJson(
  _BarangFilterOptionModel instance,
) => <String, dynamic>{'label': instance.label, 'value': instance.value};

_BarangSearchModel _$BarangSearchModelFromJson(Map<String, dynamic> json) =>
    _BarangSearchModel(
      query: json['query'] as String,
      searchFields: (json['search_fields'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$BarangSearchModelToJson(_BarangSearchModel instance) =>
    <String, dynamic>{
      'query': instance.query,
      'search_fields': instance.searchFields,
    };

_BarangModel _$BarangModelFromJson(Map<String, dynamic> json) => _BarangModel(
  itemCode: json['item_code'] as String,
  itemName: json['item_name'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  roomName: json['room_name'] as String,
  cabinetName: json['cabinet_name'] as String,
  locationInRoom: json['location_in_room'] as String,
  units:
      (json['units'] as List<dynamic>?)
          ?.map((e) => BarangUnitModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$BarangModelToJson(_BarangModel instance) =>
    <String, dynamic>{
      'item_code': instance.itemCode,
      'item_name': instance.itemName,
      'brand': instance.brand,
      'model': instance.model,
      'room_name': instance.roomName,
      'cabinet_name': instance.cabinetName,
      'location_in_room': instance.locationInRoom,
      'units': instance.units,
    };

_BarangUnitModel _$BarangUnitModelFromJson(Map<String, dynamic> json) =>
    _BarangUnitModel(
      unitNumber: (json['unit_number'] as num).toInt(),
      idEquipment: json['id_equipment'] as String,
      serialNumber: json['serial_number'] as String,
      assetTag: json['asset_tag'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$BarangUnitModelToJson(_BarangUnitModel instance) =>
    <String, dynamic>{
      'unit_number': instance.unitNumber,
      'id_equipment': instance.idEquipment,
      'serial_number': instance.serialNumber,
      'asset_tag': instance.assetTag,
      'status': instance.status,
    };

_BarangItemModel _$BarangItemModelFromJson(Map<String, dynamic> json) =>
    _BarangItemModel(
      idEquipment: json['id_equipment'] as String,
      itemName: json['item_name'] as String,
      imageUrl: json['image_url'] as String?,
      status: json['status'] as String,
      location: BarangLocationModel.fromJson(
        json['location'] as Map<String, dynamic>,
      ),
      specifications:
          (json['specifications'] as List<dynamic>?)
              ?.map(
                (e) => BarangSpecificationModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
      activeLoan: json['active_loan'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$BarangItemModelToJson(_BarangItemModel instance) =>
    <String, dynamic>{
      'id_equipment': instance.idEquipment,
      'item_name': instance.itemName,
      'image_url': instance.imageUrl,
      'status': instance.status,
      'location': instance.location,
      'specifications': instance.specifications,
      'active_loan': instance.activeLoan,
    };

_BarangLocationModel _$BarangLocationModelFromJson(Map<String, dynamic> json) =>
    _BarangLocationModel(
      roomName: json['room_name'] as String,
      cabinetName: json['cabinet_name'] as String,
      locationInRoom: json['location_in_room'] as String,
    );

Map<String, dynamic> _$BarangLocationModelToJson(
  _BarangLocationModel instance,
) => <String, dynamic>{
  'room_name': instance.roomName,
  'cabinet_name': instance.cabinetName,
  'location_in_room': instance.locationInRoom,
};

_BarangSpecificationModel _$BarangSpecificationModelFromJson(
  Map<String, dynamic> json,
) => _BarangSpecificationModel(
  label: json['label'] as String,
  value: json['value'] as String,
);

Map<String, dynamic> _$BarangSpecificationModelToJson(
  _BarangSpecificationModel instance,
) => <String, dynamic>{'label': instance.label, 'value': instance.value};
