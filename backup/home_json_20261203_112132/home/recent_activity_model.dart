import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_activity_model.freezed.dart';
part 'recent_activity_model.g.dart';

@freezed
abstract class RecentActivityModel with _$RecentActivityModel {
  const factory RecentActivityModel({
    @JsonKey(name: 'activity_id') required String activityId,
    @JsonKey(name: 'borrower_name') required String borrowerName,
    @JsonKey(name: 'borrower_role') required String borrowerRole,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'equipment_code') String? equipmentCode,
    @JsonKey(name: 'activity_time') required String activityTime,
    required String status,
  }) = _RecentActivityModel;

  factory RecentActivityModel.fromJson(Map<String, dynamic> json) =>
      _$RecentActivityModelFromJson(json);
}
