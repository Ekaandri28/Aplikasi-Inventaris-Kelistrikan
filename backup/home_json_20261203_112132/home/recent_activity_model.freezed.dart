// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_activity_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecentActivityModel {

@JsonKey(name: 'activity_id') String get activityId;@JsonKey(name: 'borrower_name') String get borrowerName;@JsonKey(name: 'borrower_role') String get borrowerRole;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'equipment_code') String? get equipmentCode;@JsonKey(name: 'activity_time') String get activityTime; String get status;
/// Create a copy of RecentActivityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentActivityModelCopyWith<RecentActivityModel> get copyWith => _$RecentActivityModelCopyWithImpl<RecentActivityModel>(this as RecentActivityModel, _$identity);

  /// Serializes this RecentActivityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecentActivityModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentActivityModel&&(identical(other.activityId, _this.activityId) || other.activityId == _this.activityId)&&(identical(other.borrowerName, _this.borrowerName) || other.borrowerName == _this.borrowerName)&&(identical(other.borrowerRole, _this.borrowerRole) || other.borrowerRole == _this.borrowerRole)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.equipmentCode, _this.equipmentCode) || other.equipmentCode == _this.equipmentCode)&&(identical(other.activityTime, _this.activityTime) || other.activityTime == _this.activityTime)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecentActivityModel;
  return Object.hash(runtimeType,_this.activityId,_this.borrowerName,_this.borrowerRole,_this.itemName,_this.equipmentCode,_this.activityTime,_this.status);
}

@override
String toString() {
  final _this = this as RecentActivityModel;
  return 'RecentActivityModel(activityId: ${_this.activityId}, borrowerName: ${_this.borrowerName}, borrowerRole: ${_this.borrowerRole}, itemName: ${_this.itemName}, equipmentCode: ${_this.equipmentCode}, activityTime: ${_this.activityTime}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $RecentActivityModelCopyWith<$Res>  {
  factory $RecentActivityModelCopyWith(RecentActivityModel value, $Res Function(RecentActivityModel) _then) = _$RecentActivityModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'activity_id') String activityId,@JsonKey(name: 'borrower_name') String borrowerName,@JsonKey(name: 'borrower_role') String borrowerRole,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'equipment_code') String? equipmentCode,@JsonKey(name: 'activity_time') String activityTime, String status
});




}
/// @nodoc
class _$RecentActivityModelCopyWithImpl<$Res>
    implements $RecentActivityModelCopyWith<$Res> {
  _$RecentActivityModelCopyWithImpl(this._self, this._then);

  final RecentActivityModel _self;
  final $Res Function(RecentActivityModel) _then;

/// Create a copy of RecentActivityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activityId = null,Object? borrowerName = null,Object? borrowerRole = null,Object? itemName = null,Object? equipmentCode = freezed,Object? activityTime = null,Object? status = null,}) {
  return _then(RecentActivityModel(
activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,borrowerRole: null == borrowerRole ? _self.borrowerRole : borrowerRole // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,equipmentCode: freezed == equipmentCode ? _self.equipmentCode : equipmentCode // ignore: cast_nullable_to_non_nullable
as String?,activityTime: null == activityTime ? _self.activityTime : activityTime // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentActivityModel].
extension RecentActivityModelPatterns on RecentActivityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentActivityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentActivityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentActivityModel value)  $default,){
final _that = this;
switch (_that) {
case _RecentActivityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentActivityModel value)?  $default,){
final _that = this;
switch (_that) {
case _RecentActivityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'activity_id')  String activityId, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'equipment_code')  String? equipmentCode, @JsonKey(name: 'activity_time')  String activityTime,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentActivityModel() when $default != null:
return $default(_that.activityId,_that.borrowerName,_that.borrowerRole,_that.itemName,_that.equipmentCode,_that.activityTime,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'activity_id')  String activityId, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'equipment_code')  String? equipmentCode, @JsonKey(name: 'activity_time')  String activityTime,  String status)  $default,) {final _that = this;
switch (_that) {
case _RecentActivityModel():
return $default(_that.activityId,_that.borrowerName,_that.borrowerRole,_that.itemName,_that.equipmentCode,_that.activityTime,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'activity_id')  String activityId, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'equipment_code')  String? equipmentCode, @JsonKey(name: 'activity_time')  String activityTime,  String status)?  $default,) {final _that = this;
switch (_that) {
case _RecentActivityModel() when $default != null:
return $default(_that.activityId,_that.borrowerName,_that.borrowerRole,_that.itemName,_that.equipmentCode,_that.activityTime,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecentActivityModel implements RecentActivityModel {
  const _RecentActivityModel({@JsonKey(name: 'activity_id') required this.activityId, @JsonKey(name: 'borrower_name') required this.borrowerName, @JsonKey(name: 'borrower_role') required this.borrowerRole, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'equipment_code') this.equipmentCode, @JsonKey(name: 'activity_time') required this.activityTime, required this.status});
  factory _RecentActivityModel.fromJson(Map<String, dynamic> json) => _$RecentActivityModelFromJson(json);

@override@JsonKey(name: 'activity_id') final  String activityId;
@override@JsonKey(name: 'borrower_name') final  String borrowerName;
@override@JsonKey(name: 'borrower_role') final  String borrowerRole;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'equipment_code') final  String? equipmentCode;
@override@JsonKey(name: 'activity_time') final  String activityTime;
@override final  String status;

/// Create a copy of RecentActivityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentActivityModelCopyWith<_RecentActivityModel> get copyWith => __$RecentActivityModelCopyWithImpl<_RecentActivityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecentActivityModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentActivityModel&&(identical(other.activityId, activityId) || other.activityId == activityId)&&(identical(other.borrowerName, borrowerName) || other.borrowerName == borrowerName)&&(identical(other.borrowerRole, borrowerRole) || other.borrowerRole == borrowerRole)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.equipmentCode, equipmentCode) || other.equipmentCode == equipmentCode)&&(identical(other.activityTime, activityTime) || other.activityTime == activityTime)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,activityId,borrowerName,borrowerRole,itemName,equipmentCode,activityTime,status);
}

@override
String toString() {
    return 'RecentActivityModel(activityId: $activityId, borrowerName: $borrowerName, borrowerRole: $borrowerRole, itemName: $itemName, equipmentCode: $equipmentCode, activityTime: $activityTime, status: $status)';
}


}

/// @nodoc
abstract mixin class _$RecentActivityModelCopyWith<$Res> implements $RecentActivityModelCopyWith<$Res> {
  factory _$RecentActivityModelCopyWith(_RecentActivityModel value, $Res Function(_RecentActivityModel) _then) = __$RecentActivityModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'activity_id') String activityId,@JsonKey(name: 'borrower_name') String borrowerName,@JsonKey(name: 'borrower_role') String borrowerRole,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'equipment_code') String? equipmentCode,@JsonKey(name: 'activity_time') String activityTime, String status
});




}
/// @nodoc
class __$RecentActivityModelCopyWithImpl<$Res>
    implements _$RecentActivityModelCopyWith<$Res> {
  __$RecentActivityModelCopyWithImpl(this._self, this._then);

  final _RecentActivityModel _self;
  final $Res Function(_RecentActivityModel) _then;

/// Create a copy of RecentActivityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activityId = null,Object? borrowerName = null,Object? borrowerRole = null,Object? itemName = null,Object? equipmentCode = freezed,Object? activityTime = null,Object? status = null,}) {
  return _then(_RecentActivityModel(
activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,borrowerRole: null == borrowerRole ? _self.borrowerRole : borrowerRole // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,equipmentCode: freezed == equipmentCode ? _self.equipmentCode : equipmentCode // ignore: cast_nullable_to_non_nullable
as String?,activityTime: null == activityTime ? _self.activityTime : activityTime // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
