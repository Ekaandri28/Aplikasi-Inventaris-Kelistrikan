// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PopularItemModel _$PopularItemModelFromJson(Map<String, dynamic> json) =>
    _PopularItemModel(
      itemCode: json['item_code'] as String,
      itemName: json['item_name'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      borrowCount: (json['borrow_count'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
    );

Map<String, dynamic> _$PopularItemModelToJson(_PopularItemModel instance) =>
    <String, dynamic>{
      'item_code': instance.itemCode,
      'item_name': instance.itemName,
      'brand': instance.brand,
      'model': instance.model,
      'borrow_count': instance.borrowCount,
      'percentage': instance.percentage,
    };
