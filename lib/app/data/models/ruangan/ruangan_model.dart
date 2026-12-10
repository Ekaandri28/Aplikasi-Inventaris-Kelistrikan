import 'package:freezed_annotation/freezed_annotation.dart';

part 'ruangan_model.freezed.dart';
part 'ruangan_model.g.dart';

@freezed
abstract class RuanganResponseModel with _$RuanganResponseModel {
  const factory RuanganResponseModel({
    required RuanganSearchModel search,
    @Default(0) @JsonKey(name: 'total_units') int totalUnits,
    @Default([]) List<RuanganModel> data,
    required RuanganFilterConfigModel filters,
  }) = _RuanganResponseModel;

  factory RuanganResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganResponseModelFromJson(json);
}

@freezed
abstract class RuanganSearchModel with _$RuanganSearchModel {
  const factory RuanganSearchModel({
    required String placeholder,
    @JsonKey(name: 'search_fields') required List<String> searchFields,
    @JsonKey(name: 'match_type') required String matchType,
    @JsonKey(name: 'case_sensitive') required bool caseSensitive,
    @JsonKey(name: 'trim_query') required bool trimQuery,
  }) = _RuanganSearchModel;

  factory RuanganSearchModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganSearchModelFromJson(json);
}

@freezed
abstract class RuanganModel with _$RuanganModel {
  const factory RuanganModel({
    @JsonKey(name: 'room_name') required String roomName,
    required String description,
    @JsonKey(name: 'person_in_charge') required String personInCharge,
    required String status,
    required int available,
    required int total,
  }) = _RuanganModel;

  factory RuanganModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganModelFromJson(json);

  const RuanganModel._();

  int get availabilityPercentage =>
      total == 0 ? 0 : ((available / total) * 100).round();
}

@freezed
abstract class RuanganFilterConfigModel with _$RuanganFilterConfigModel {
  const factory RuanganFilterConfigModel({
    required RuanganAvailabilityFilterModel availability,
    required RuanganConditionFilterModel condition,
    required RuanganSortFilterModel sort,
  }) = _RuanganFilterConfigModel;

  factory RuanganFilterConfigModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganFilterConfigModelFromJson(json);
}

@freezed
abstract class RuanganAvailabilityFilterModel
    with _$RuanganAvailabilityFilterModel {
  const factory RuanganAvailabilityFilterModel({
    required String label,
    required String description,
    required String field,
    required List<RuanganFilterOptionModel> options,
  }) = _RuanganAvailabilityFilterModel;

  factory RuanganAvailabilityFilterModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganAvailabilityFilterModelFromJson(json);
}

@freezed
abstract class RuanganConditionFilterModel with _$RuanganConditionFilterModel {
  const factory RuanganConditionFilterModel({
    required String label,
    required String description,
    required String field,
    required List<RuanganFilterOptionModel> options,
  }) = _RuanganConditionFilterModel;

  factory RuanganConditionFilterModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganConditionFilterModelFromJson(json);
}

@freezed
abstract class RuanganSortFilterModel with _$RuanganSortFilterModel {
  const factory RuanganSortFilterModel({
    required String label,
    required String description,
    required List<RuanganFilterOptionModel> options,
  }) = _RuanganSortFilterModel;

  factory RuanganSortFilterModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganSortFilterModelFromJson(json);
}

@freezed
abstract class RuanganFilterOptionModel with _$RuanganFilterOptionModel {
  const factory RuanganFilterOptionModel({
    required String label,
    required String value,
    double? min,
    double? max,
  }) = _RuanganFilterOptionModel;

  factory RuanganFilterOptionModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganFilterOptionModelFromJson(json);
}
