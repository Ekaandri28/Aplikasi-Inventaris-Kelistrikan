// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ruangan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RuanganResponseModel _$RuanganResponseModelFromJson(
  Map<String, dynamic> json,
) => _RuanganResponseModel(
  search: RuanganSearchModel.fromJson(json['search'] as Map<String, dynamic>),
  totalUnits: (json['total_units'] as num?)?.toInt() ?? 0,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => RuanganModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  filters: RuanganFilterConfigModel.fromJson(
    json['filters'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$RuanganResponseModelToJson(
  _RuanganResponseModel instance,
) => <String, dynamic>{
  'search': instance.search,
  'total_units': instance.totalUnits,
  'data': instance.data,
  'filters': instance.filters,
};

_RuanganSearchModel _$RuanganSearchModelFromJson(Map<String, dynamic> json) =>
    _RuanganSearchModel(
      placeholder: json['placeholder'] as String,
      searchFields: (json['search_fields'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      matchType: json['match_type'] as String,
      caseSensitive: json['case_sensitive'] as bool,
      trimQuery: json['trim_query'] as bool,
    );

Map<String, dynamic> _$RuanganSearchModelToJson(_RuanganSearchModel instance) =>
    <String, dynamic>{
      'placeholder': instance.placeholder,
      'search_fields': instance.searchFields,
      'match_type': instance.matchType,
      'case_sensitive': instance.caseSensitive,
      'trim_query': instance.trimQuery,
    };

_RuanganModel _$RuanganModelFromJson(Map<String, dynamic> json) =>
    _RuanganModel(
      roomName: json['room_name'] as String,
      description: json['description'] as String,
      personInCharge: json['person_in_charge'] as String,
      status: json['status'] as String,
      available: (json['available'] as num).toInt(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$RuanganModelToJson(_RuanganModel instance) =>
    <String, dynamic>{
      'room_name': instance.roomName,
      'description': instance.description,
      'person_in_charge': instance.personInCharge,
      'status': instance.status,
      'available': instance.available,
      'total': instance.total,
    };

_RuanganFilterConfigModel _$RuanganFilterConfigModelFromJson(
  Map<String, dynamic> json,
) => _RuanganFilterConfigModel(
  availability: RuanganAvailabilityFilterModel.fromJson(
    json['availability'] as Map<String, dynamic>,
  ),
  condition: RuanganConditionFilterModel.fromJson(
    json['condition'] as Map<String, dynamic>,
  ),
  sort: RuanganSortFilterModel.fromJson(json['sort'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RuanganFilterConfigModelToJson(
  _RuanganFilterConfigModel instance,
) => <String, dynamic>{
  'availability': instance.availability,
  'condition': instance.condition,
  'sort': instance.sort,
};

_RuanganAvailabilityFilterModel _$RuanganAvailabilityFilterModelFromJson(
  Map<String, dynamic> json,
) => _RuanganAvailabilityFilterModel(
  label: json['label'] as String,
  description: json['description'] as String,
  field: json['field'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => RuanganFilterOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RuanganAvailabilityFilterModelToJson(
  _RuanganAvailabilityFilterModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'description': instance.description,
  'field': instance.field,
  'options': instance.options,
};

_RuanganConditionFilterModel _$RuanganConditionFilterModelFromJson(
  Map<String, dynamic> json,
) => _RuanganConditionFilterModel(
  label: json['label'] as String,
  description: json['description'] as String,
  field: json['field'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => RuanganFilterOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RuanganConditionFilterModelToJson(
  _RuanganConditionFilterModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'description': instance.description,
  'field': instance.field,
  'options': instance.options,
};

_RuanganSortFilterModel _$RuanganSortFilterModelFromJson(
  Map<String, dynamic> json,
) => _RuanganSortFilterModel(
  label: json['label'] as String,
  description: json['description'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => RuanganFilterOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RuanganSortFilterModelToJson(
  _RuanganSortFilterModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'description': instance.description,
  'options': instance.options,
};

_RuanganFilterOptionModel _$RuanganFilterOptionModelFromJson(
  Map<String, dynamic> json,
) => _RuanganFilterOptionModel(
  label: json['label'] as String,
  value: json['value'] as String,
  min: (json['min'] as num?)?.toDouble(),
  max: (json['max'] as num?)?.toDouble(),
);

Map<String, dynamic> _$RuanganFilterOptionModelToJson(
  _RuanganFilterOptionModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'value': instance.value,
  'min': instance.min,
  'max': instance.max,
};
