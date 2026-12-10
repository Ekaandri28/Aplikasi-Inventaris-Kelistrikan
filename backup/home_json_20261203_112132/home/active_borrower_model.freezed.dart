// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_borrower_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveBorrowerModel {

 String get initials;@JsonKey(name: 'borrower_name') String get borrowerName;@JsonKey(name: 'borrower_role') String get borrowerRole;@JsonKey(name: 'borrowing_count') int get borrowingCount;@JsonKey(name: 'punctuality_percentage') int get punctualityPercentage;
/// Create a copy of ActiveBorrowerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveBorrowerModelCopyWith<ActiveBorrowerModel> get copyWith => _$ActiveBorrowerModelCopyWithImpl<ActiveBorrowerModel>(this as ActiveBorrowerModel, _$identity);

  /// Serializes this ActiveBorrowerModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActiveBorrowerModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveBorrowerModel&&(identical(other.initials, _this.initials) || other.initials == _this.initials)&&(identical(other.borrowerName, _this.borrowerName) || other.borrowerName == _this.borrowerName)&&(identical(other.borrowerRole, _this.borrowerRole) || other.borrowerRole == _this.borrowerRole)&&(identical(other.borrowingCount, _this.borrowingCount) || other.borrowingCount == _this.borrowingCount)&&(identical(other.punctualityPercentage, _this.punctualityPercentage) || other.punctualityPercentage == _this.punctualityPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveBorrowerModel;
  return Object.hash(runtimeType,_this.initials,_this.borrowerName,_this.borrowerRole,_this.borrowingCount,_this.punctualityPercentage);
}

@override
String toString() {
  final _this = this as ActiveBorrowerModel;
  return 'ActiveBorrowerModel(initials: ${_this.initials}, borrowerName: ${_this.borrowerName}, borrowerRole: ${_this.borrowerRole}, borrowingCount: ${_this.borrowingCount}, punctualityPercentage: ${_this.punctualityPercentage})';
}


}

/// @nodoc
abstract mixin class $ActiveBorrowerModelCopyWith<$Res>  {
  factory $ActiveBorrowerModelCopyWith(ActiveBorrowerModel value, $Res Function(ActiveBorrowerModel) _then) = _$ActiveBorrowerModelCopyWithImpl;
@useResult
$Res call({
 String initials,@JsonKey(name: 'borrower_name') String borrowerName,@JsonKey(name: 'borrower_role') String borrowerRole,@JsonKey(name: 'borrowing_count') int borrowingCount,@JsonKey(name: 'punctuality_percentage') int punctualityPercentage
});




}
/// @nodoc
class _$ActiveBorrowerModelCopyWithImpl<$Res>
    implements $ActiveBorrowerModelCopyWith<$Res> {
  _$ActiveBorrowerModelCopyWithImpl(this._self, this._then);

  final ActiveBorrowerModel _self;
  final $Res Function(ActiveBorrowerModel) _then;

/// Create a copy of ActiveBorrowerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initials = null,Object? borrowerName = null,Object? borrowerRole = null,Object? borrowingCount = null,Object? punctualityPercentage = null,}) {
  return _then(ActiveBorrowerModel(
initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,borrowerRole: null == borrowerRole ? _self.borrowerRole : borrowerRole // ignore: cast_nullable_to_non_nullable
as String,borrowingCount: null == borrowingCount ? _self.borrowingCount : borrowingCount // ignore: cast_nullable_to_non_nullable
as int,punctualityPercentage: null == punctualityPercentage ? _self.punctualityPercentage : punctualityPercentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveBorrowerModel].
extension ActiveBorrowerModelPatterns on ActiveBorrowerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveBorrowerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveBorrowerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveBorrowerModel value)  $default,){
final _that = this;
switch (_that) {
case _ActiveBorrowerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveBorrowerModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveBorrowerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String initials, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'borrowing_count')  int borrowingCount, @JsonKey(name: 'punctuality_percentage')  int punctualityPercentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveBorrowerModel() when $default != null:
return $default(_that.initials,_that.borrowerName,_that.borrowerRole,_that.borrowingCount,_that.punctualityPercentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String initials, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'borrowing_count')  int borrowingCount, @JsonKey(name: 'punctuality_percentage')  int punctualityPercentage)  $default,) {final _that = this;
switch (_that) {
case _ActiveBorrowerModel():
return $default(_that.initials,_that.borrowerName,_that.borrowerRole,_that.borrowingCount,_that.punctualityPercentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String initials, @JsonKey(name: 'borrower_name')  String borrowerName, @JsonKey(name: 'borrower_role')  String borrowerRole, @JsonKey(name: 'borrowing_count')  int borrowingCount, @JsonKey(name: 'punctuality_percentage')  int punctualityPercentage)?  $default,) {final _that = this;
switch (_that) {
case _ActiveBorrowerModel() when $default != null:
return $default(_that.initials,_that.borrowerName,_that.borrowerRole,_that.borrowingCount,_that.punctualityPercentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveBorrowerModel implements ActiveBorrowerModel {
  const _ActiveBorrowerModel({required this.initials, @JsonKey(name: 'borrower_name') required this.borrowerName, @JsonKey(name: 'borrower_role') required this.borrowerRole, @JsonKey(name: 'borrowing_count') required this.borrowingCount, @JsonKey(name: 'punctuality_percentage') required this.punctualityPercentage});
  factory _ActiveBorrowerModel.fromJson(Map<String, dynamic> json) => _$ActiveBorrowerModelFromJson(json);

@override final  String initials;
@override@JsonKey(name: 'borrower_name') final  String borrowerName;
@override@JsonKey(name: 'borrower_role') final  String borrowerRole;
@override@JsonKey(name: 'borrowing_count') final  int borrowingCount;
@override@JsonKey(name: 'punctuality_percentage') final  int punctualityPercentage;

/// Create a copy of ActiveBorrowerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveBorrowerModelCopyWith<_ActiveBorrowerModel> get copyWith => __$ActiveBorrowerModelCopyWithImpl<_ActiveBorrowerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveBorrowerModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveBorrowerModel&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.borrowerName, borrowerName) || other.borrowerName == borrowerName)&&(identical(other.borrowerRole, borrowerRole) || other.borrowerRole == borrowerRole)&&(identical(other.borrowingCount, borrowingCount) || other.borrowingCount == borrowingCount)&&(identical(other.punctualityPercentage, punctualityPercentage) || other.punctualityPercentage == punctualityPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,initials,borrowerName,borrowerRole,borrowingCount,punctualityPercentage);
}

@override
String toString() {
    return 'ActiveBorrowerModel(initials: $initials, borrowerName: $borrowerName, borrowerRole: $borrowerRole, borrowingCount: $borrowingCount, punctualityPercentage: $punctualityPercentage)';
}


}

/// @nodoc
abstract mixin class _$ActiveBorrowerModelCopyWith<$Res> implements $ActiveBorrowerModelCopyWith<$Res> {
  factory _$ActiveBorrowerModelCopyWith(_ActiveBorrowerModel value, $Res Function(_ActiveBorrowerModel) _then) = __$ActiveBorrowerModelCopyWithImpl;
@override @useResult
$Res call({
 String initials,@JsonKey(name: 'borrower_name') String borrowerName,@JsonKey(name: 'borrower_role') String borrowerRole,@JsonKey(name: 'borrowing_count') int borrowingCount,@JsonKey(name: 'punctuality_percentage') int punctualityPercentage
});




}
/// @nodoc
class __$ActiveBorrowerModelCopyWithImpl<$Res>
    implements _$ActiveBorrowerModelCopyWith<$Res> {
  __$ActiveBorrowerModelCopyWithImpl(this._self, this._then);

  final _ActiveBorrowerModel _self;
  final $Res Function(_ActiveBorrowerModel) _then;

/// Create a copy of ActiveBorrowerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initials = null,Object? borrowerName = null,Object? borrowerRole = null,Object? borrowingCount = null,Object? punctualityPercentage = null,}) {
  return _then(_ActiveBorrowerModel(
initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,borrowerRole: null == borrowerRole ? _self.borrowerRole : borrowerRole // ignore: cast_nullable_to_non_nullable
as String,borrowingCount: null == borrowingCount ? _self.borrowingCount : borrowingCount // ignore: cast_nullable_to_non_nullable
as int,punctualityPercentage: null == punctualityPercentage ? _self.punctualityPercentage : punctualityPercentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
