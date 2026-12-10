import 'package:freezed_annotation/freezed_annotation.dart';

part 'barang_model.freezed.dart';
part 'barang_model.g.dart';

@freezed
abstract class BarangResponseModel with _$BarangResponseModel {
  const factory BarangResponseModel({
    required BarangSummaryModel summary,
    @JsonKey(name: 'filter_options')
    required BarangFilterOptionsModel filterOptions,
    required BarangSearchModel search,
    @Default([]) List<BarangModel> data,
    @Default([]) List<BarangItemModel> items,
  }) = _BarangResponseModel;

  factory BarangResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BarangResponseModelFromJson(json);
}

@freezed
abstract class BarangSummaryModel with _$BarangSummaryModel {
  const factory BarangSummaryModel({
    @JsonKey(name: 'total_units') required int totalUnits,
    @JsonKey(name: 'ready_units') required int readyUnits,
    @JsonKey(name: 'borrowed_units') required int borrowedUnits,
    @JsonKey(name: 'maintenance_units') required int maintenanceUnits,
  }) = _BarangSummaryModel;

  factory BarangSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$BarangSummaryModelFromJson(json);
}

@freezed
abstract class BarangFilterOptionsModel with _$BarangFilterOptionsModel {
  const factory BarangFilterOptionsModel({
    required List<BarangFilterOptionModel> status,
    @JsonKey(name: 'room_name') required List<BarangFilterOptionModel> roomName,
  }) = _BarangFilterOptionsModel;

  factory BarangFilterOptionsModel.fromJson(Map<String, dynamic> json) =>
      _$BarangFilterOptionsModelFromJson(json);
}

@freezed
abstract class BarangFilterOptionModel with _$BarangFilterOptionModel {
  const factory BarangFilterOptionModel({
    required String label,
    String? value,
  }) = _BarangFilterOptionModel;

  factory BarangFilterOptionModel.fromJson(Map<String, dynamic> json) =>
      _$BarangFilterOptionModelFromJson(json);
}

@freezed
abstract class BarangSearchModel with _$BarangSearchModel {
  const factory BarangSearchModel({
    required String query,
    @JsonKey(name: 'search_fields') required List<String> searchFields,
  }) = _BarangSearchModel;

  factory BarangSearchModel.fromJson(Map<String, dynamic> json) =>
      _$BarangSearchModelFromJson(json);
}

@freezed
abstract class BarangModel with _$BarangModel {
  const factory BarangModel({
    @JsonKey(name: 'item_code') required String itemCode,
    @JsonKey(name: 'item_name') required String itemName,
    required String brand,
    required String model,
    @JsonKey(name: 'room_name') required String roomName,
    @JsonKey(name: 'cabinet_name') required String cabinetName,
    @JsonKey(name: 'location_in_room') required String locationInRoom,
    @Default([]) List<BarangUnitModel> units,
  }) = _BarangModel;

  factory BarangModel.fromJson(Map<String, dynamic> json) =>
      _$BarangModelFromJson(json);
}

@freezed
abstract class BarangUnitModel with _$BarangUnitModel {
  const factory BarangUnitModel({
    @JsonKey(name: 'unit_number') required int unitNumber,
    @JsonKey(name: 'id_equipment') required String idEquipment,
    @JsonKey(name: 'serial_number') required String serialNumber,
    @JsonKey(name: 'asset_tag') required String assetTag,
    required String status,
  }) = _BarangUnitModel;

  factory BarangUnitModel.fromJson(Map<String, dynamic> json) =>
      _$BarangUnitModelFromJson(json);
}

@freezed
abstract class BarangItemModel with _$BarangItemModel {
  const factory BarangItemModel({
    @JsonKey(name: 'id_equipment') required String idEquipment,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'image_url') String? imageUrl,
    required String status,
    required BarangLocationModel location,
    @Default([]) List<BarangSpecificationModel> specifications,
    @JsonKey(name: 'active_loan') Map<String, dynamic>? activeLoan,
  }) = _BarangItemModel;

  factory BarangItemModel.fromJson(Map<String, dynamic> json) =>
      _$BarangItemModelFromJson(json);
}

@freezed
abstract class BarangLocationModel with _$BarangLocationModel {
  const factory BarangLocationModel({
    @JsonKey(name: 'room_name') required String roomName,
    @JsonKey(name: 'cabinet_name') required String cabinetName,
    @JsonKey(name: 'location_in_room') required String locationInRoom,
  }) = _BarangLocationModel;

  factory BarangLocationModel.fromJson(Map<String, dynamic> json) =>
      _$BarangLocationModelFromJson(json);
}

@freezed
abstract class BarangSpecificationModel with _$BarangSpecificationModel {
  const factory BarangSpecificationModel({
    required String label,
    required String value,
  }) = _BarangSpecificationModel;

  factory BarangSpecificationModel.fromJson(Map<String, dynamic> json) =>
      _$BarangSpecificationModelFromJson(json);
}
