import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_borrower_model.freezed.dart';
part 'active_borrower_model.g.dart';

@freezed
abstract class ActiveBorrowerModel with _$ActiveBorrowerModel {
  const factory ActiveBorrowerModel({
    required String initials,
    @JsonKey(name: 'borrower_name') required String borrowerName,
    @JsonKey(name: 'borrower_role') required String borrowerRole,
    @JsonKey(name: 'borrowing_count') required int borrowingCount,
    @JsonKey(name: 'punctuality_percentage') required int punctualityPercentage,
  }) = _ActiveBorrowerModel;

  factory ActiveBorrowerModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveBorrowerModelFromJson(json);
}
