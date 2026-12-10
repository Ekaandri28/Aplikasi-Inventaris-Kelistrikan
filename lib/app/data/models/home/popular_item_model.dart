import 'package:freezed_annotation/freezed_annotation.dart';

part 'popular_item_model.freezed.dart';
part 'popular_item_model.g.dart';

@freezed
abstract class PopularItemModel with _$PopularItemModel {
  const factory PopularItemModel({
    @JsonKey(name: 'item_code') required String itemCode,
    @JsonKey(name: 'item_name') required String itemName,
    required String brand,
    required String model,
    @JsonKey(name: 'borrow_count') required int borrowCount,
    required double percentage,
  }) = _PopularItemModel;

  factory PopularItemModel.fromJson(Map<String, dynamic> json) =>
      _$PopularItemModelFromJson(json);
}
