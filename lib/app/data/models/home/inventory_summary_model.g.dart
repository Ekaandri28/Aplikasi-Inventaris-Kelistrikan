// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventorySummaryModel _$InventorySummaryModelFromJson(
  Map<String, dynamic> json,
) => _InventorySummaryModel(
  totalUnits: (json['total_units'] as num).toInt(),
  readyUnits: (json['ready_units'] as num).toInt(),
  maintenanceUnits: (json['maintenance_units'] as num).toInt(),
  readyPercentage: (json['ready_percentage'] as num).toDouble(),
  maintenancePercentage: (json['maintenance_percentage'] as num).toDouble(),
  totalBorrowers: (json['total_borrowers'] as num).toInt(),
  activeLoans: (json['active_loans'] as num).toInt(),
  returnedLoans: (json['returned_loans'] as num).toInt(),
  overdueLoans: (json['overdue_loans'] as num).toInt(),
  goodConditionPercentage: (json['good_condition_percentage'] as num)
      .toDouble(),
  punctualityPercentage: (json['punctuality_percentage'] as num).toDouble(),
);

Map<String, dynamic> _$InventorySummaryModelToJson(
  _InventorySummaryModel instance,
) => <String, dynamic>{
  'total_units': instance.totalUnits,
  'ready_units': instance.readyUnits,
  'maintenance_units': instance.maintenanceUnits,
  'ready_percentage': instance.readyPercentage,
  'maintenance_percentage': instance.maintenancePercentage,
  'total_borrowers': instance.totalBorrowers,
  'active_loans': instance.activeLoans,
  'returned_loans': instance.returnedLoans,
  'overdue_loans': instance.overdueLoans,
  'good_condition_percentage': instance.goodConditionPercentage,
  'punctuality_percentage': instance.punctualityPercentage,
};
