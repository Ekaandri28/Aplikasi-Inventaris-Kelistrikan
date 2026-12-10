// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecentActivityModel _$RecentActivityModelFromJson(Map<String, dynamic> json) =>
    _RecentActivityModel(
      activityId: json['activity_id'] as String,
      borrowerName: json['borrower_name'] as String,
      borrowerRole: json['borrower_role'] as String,
      itemName: json['item_name'] as String,
      equipmentCode: json['equipment_code'] as String?,
      activityTime: json['activity_time'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$RecentActivityModelToJson(
  _RecentActivityModel instance,
) => <String, dynamic>{
  'activity_id': instance.activityId,
  'borrower_name': instance.borrowerName,
  'borrower_role': instance.borrowerRole,
  'item_name': instance.itemName,
  'equipment_code': instance.equipmentCode,
  'activity_time': instance.activityTime,
  'status': instance.status,
};
