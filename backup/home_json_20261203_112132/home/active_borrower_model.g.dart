// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_borrower_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveBorrowerModel _$ActiveBorrowerModelFromJson(Map<String, dynamic> json) =>
    _ActiveBorrowerModel(
      initials: json['initials'] as String,
      borrowerName: json['borrower_name'] as String,
      borrowerRole: json['borrower_role'] as String,
      borrowingCount: (json['borrowing_count'] as num).toInt(),
      punctualityPercentage: (json['punctuality_percentage'] as num).toInt(),
    );

Map<String, dynamic> _$ActiveBorrowerModelToJson(
  _ActiveBorrowerModel instance,
) => <String, dynamic>{
  'initials': instance.initials,
  'borrower_name': instance.borrowerName,
  'borrower_role': instance.borrowerRole,
  'borrowing_count': instance.borrowingCount,
  'punctuality_percentage': instance.punctualityPercentage,
};
