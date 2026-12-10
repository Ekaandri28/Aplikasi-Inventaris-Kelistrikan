import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_summary_model.freezed.dart';
part 'inventory_summary_model.g.dart';

@freezed
abstract class InventorySummaryModel with _$InventorySummaryModel {
  const factory InventorySummaryModel({
    @JsonKey(name: 'total_units') required int totalUnits,
    @JsonKey(name: 'ready_units') required int readyUnits,
    @JsonKey(name: 'maintenance_units') required int maintenanceUnits,
    @JsonKey(name: 'ready_percentage') required double readyPercentage,
    @JsonKey(name: 'maintenance_percentage')
    required double maintenancePercentage,
    @JsonKey(name: 'total_borrowers') required int totalBorrowers,
    @JsonKey(name: 'active_loans') required int activeLoans,
    @JsonKey(name: 'returned_loans') required int returnedLoans,
    @JsonKey(name: 'overdue_loans') required int overdueLoans,
    @JsonKey(name: 'good_condition_percentage')
    required double goodConditionPercentage,
    @JsonKey(name: 'punctuality_percentage')
    required double punctualityPercentage,
  }) = _InventorySummaryModel;

  factory InventorySummaryModel.fromJson(Map<String, dynamic> json) =>
      _$InventorySummaryModelFromJson(json);
}
