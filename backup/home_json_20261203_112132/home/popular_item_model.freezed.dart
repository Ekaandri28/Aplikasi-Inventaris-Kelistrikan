// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PopularItemModel {

@JsonKey(name: 'item_code') String get itemCode;@JsonKey(name: 'item_name') String get itemName; String get brand; String get model;@JsonKey(name: 'borrow_count') int get borrowCount; double get percentage;
/// Create a copy of PopularItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PopularItemModelCopyWith<PopularItemModel> get copyWith => _$PopularItemModelCopyWithImpl<PopularItemModel>(this as PopularItemModel, _$identity);

  /// Serializes this PopularItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PopularItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PopularItemModel&&(identical(other.itemCode, _this.itemCode) || other.itemCode == _this.itemCode)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.borrowCount, _this.borrowCount) || other.borrowCount == _this.borrowCount)&&(identical(other.percentage, _this.percentage) || other.percentage == _this.percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PopularItemModel;
  return Object.hash(runtimeType,_this.itemCode,_this.itemName,_this.brand,_this.model,_this.borrowCount,_this.percentage);
}

@override
String toString() {
  final _this = this as PopularItemModel;
  return 'PopularItemModel(itemCode: ${_this.itemCode}, itemName: ${_this.itemName}, brand: ${_this.brand}, model: ${_this.model}, borrowCount: ${_this.borrowCount}, percentage: ${_this.percentage})';
}


}

/// @nodoc
abstract mixin class $PopularItemModelCopyWith<$Res>  {
  factory $PopularItemModelCopyWith(PopularItemModel value, $Res Function(PopularItemModel) _then) = _$PopularItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, String brand, String model,@JsonKey(name: 'borrow_count') int borrowCount, double percentage
});




}
/// @nodoc
class _$PopularItemModelCopyWithImpl<$Res>
    implements $PopularItemModelCopyWith<$Res> {
  _$PopularItemModelCopyWithImpl(this._self, this._then);

  final PopularItemModel _self;
  final $Res Function(PopularItemModel) _then;

/// Create a copy of PopularItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = null,Object? itemName = null,Object? brand = null,Object? model = null,Object? borrowCount = null,Object? percentage = null,}) {
  return _then(PopularItemModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,borrowCount: null == borrowCount ? _self.borrowCount : borrowCount // ignore: cast_nullable_to_non_nullable
as int,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PopularItemModel].
extension PopularItemModelPatterns on PopularItemModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PopularItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PopularItemModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PopularItemModel value)  $default,){
final _that = this;
switch (_that) {
case _PopularItemModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PopularItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _PopularItemModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'borrow_count')  int borrowCount,  double percentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PopularItemModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.borrowCount,_that.percentage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'borrow_count')  int borrowCount,  double percentage)  $default,) {final _that = this;
switch (_that) {
case _PopularItemModel():
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.borrowCount,_that.percentage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'borrow_count')  int borrowCount,  double percentage)?  $default,) {final _that = this;
switch (_that) {
case _PopularItemModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.borrowCount,_that.percentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PopularItemModel implements PopularItemModel {
  const _PopularItemModel({@JsonKey(name: 'item_code') required this.itemCode, @JsonKey(name: 'item_name') required this.itemName, required this.brand, required this.model, @JsonKey(name: 'borrow_count') required this.borrowCount, required this.percentage});
  factory _PopularItemModel.fromJson(Map<String, dynamic> json) => _$PopularItemModelFromJson(json);

@override@JsonKey(name: 'item_code') final  String itemCode;
@override@JsonKey(name: 'item_name') final  String itemName;
@override final  String brand;
@override final  String model;
@override@JsonKey(name: 'borrow_count') final  int borrowCount;
@override final  double percentage;

/// Create a copy of PopularItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PopularItemModelCopyWith<_PopularItemModel> get copyWith => __$PopularItemModelCopyWithImpl<_PopularItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PopularItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PopularItemModel&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.borrowCount, borrowCount) || other.borrowCount == borrowCount)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemCode,itemName,brand,model,borrowCount,percentage);
}

@override
String toString() {
    return 'PopularItemModel(itemCode: $itemCode, itemName: $itemName, brand: $brand, model: $model, borrowCount: $borrowCount, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class _$PopularItemModelCopyWith<$Res> implements $PopularItemModelCopyWith<$Res> {
  factory _$PopularItemModelCopyWith(_PopularItemModel value, $Res Function(_PopularItemModel) _then) = __$PopularItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, String brand, String model,@JsonKey(name: 'borrow_count') int borrowCount, double percentage
});




}
/// @nodoc
class __$PopularItemModelCopyWithImpl<$Res>
    implements _$PopularItemModelCopyWith<$Res> {
  __$PopularItemModelCopyWithImpl(this._self, this._then);

  final _PopularItemModel _self;
  final $Res Function(_PopularItemModel) _then;

/// Create a copy of PopularItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = null,Object? itemName = null,Object? brand = null,Object? model = null,Object? borrowCount = null,Object? percentage = null,}) {
  return _then(_PopularItemModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,borrowCount: null == borrowCount ? _self.borrowCount : borrowCount // ignore: cast_nullable_to_non_nullable
as int,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
