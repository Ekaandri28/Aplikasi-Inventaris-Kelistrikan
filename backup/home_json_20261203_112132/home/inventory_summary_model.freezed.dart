// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventorySummaryModel {

@JsonKey(name: 'total_units') int get totalUnits;@JsonKey(name: 'ready_units') int get readyUnits;@JsonKey(name: 'maintenance_units') int get maintenanceUnits;@JsonKey(name: 'ready_percentage') double get readyPercentage;@JsonKey(name: 'maintenance_percentage') double get maintenancePercentage;@JsonKey(name: 'total_borrowers') int get totalBorrowers;@JsonKey(name: 'active_loans') int get activeLoans;@JsonKey(name: 'returned_loans') int get returnedLoans;@JsonKey(name: 'overdue_loans') int get overdueLoans;@JsonKey(name: 'good_condition_percentage') double get goodConditionPercentage;@JsonKey(name: 'punctuality_percentage') double get punctualityPercentage;
/// Create a copy of InventorySummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySummaryModelCopyWith<InventorySummaryModel> get copyWith => _$InventorySummaryModelCopyWithImpl<InventorySummaryModel>(this as InventorySummaryModel, _$identity);

  /// Serializes this InventorySummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventorySummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySummaryModel&&(identical(other.totalUnits, _this.totalUnits) || other.totalUnits == _this.totalUnits)&&(identical(other.readyUnits, _this.readyUnits) || other.readyUnits == _this.readyUnits)&&(identical(other.maintenanceUnits, _this.maintenanceUnits) || other.maintenanceUnits == _this.maintenanceUnits)&&(identical(other.readyPercentage, _this.readyPercentage) || other.readyPercentage == _this.readyPercentage)&&(identical(other.maintenancePercentage, _this.maintenancePercentage) || other.maintenancePercentage == _this.maintenancePercentage)&&(identical(other.totalBorrowers, _this.totalBorrowers) || other.totalBorrowers == _this.totalBorrowers)&&(identical(other.activeLoans, _this.activeLoans) || other.activeLoans == _this.activeLoans)&&(identical(other.returnedLoans, _this.returnedLoans) || other.returnedLoans == _this.returnedLoans)&&(identical(other.overdueLoans, _this.overdueLoans) || other.overdueLoans == _this.overdueLoans)&&(identical(other.goodConditionPercentage, _this.goodConditionPercentage) || other.goodConditionPercentage == _this.goodConditionPercentage)&&(identical(other.punctualityPercentage, _this.punctualityPercentage) || other.punctualityPercentage == _this.punctualityPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventorySummaryModel;
  return Object.hash(runtimeType,_this.totalUnits,_this.readyUnits,_this.maintenanceUnits,_this.readyPercentage,_this.maintenancePercentage,_this.totalBorrowers,_this.activeLoans,_this.returnedLoans,_this.overdueLoans,_this.goodConditionPercentage,_this.punctualityPercentage);
}

@override
String toString() {
  final _this = this as InventorySummaryModel;
  return 'InventorySummaryModel(totalUnits: ${_this.totalUnits}, readyUnits: ${_this.readyUnits}, maintenanceUnits: ${_this.maintenanceUnits}, readyPercentage: ${_this.readyPercentage}, maintenancePercentage: ${_this.maintenancePercentage}, totalBorrowers: ${_this.totalBorrowers}, activeLoans: ${_this.activeLoans}, returnedLoans: ${_this.returnedLoans}, overdueLoans: ${_this.overdueLoans}, goodConditionPercentage: ${_this.goodConditionPercentage}, punctualityPercentage: ${_this.punctualityPercentage})';
}


}

/// @nodoc
abstract mixin class $InventorySummaryModelCopyWith<$Res>  {
  factory $InventorySummaryModelCopyWith(InventorySummaryModel value, $Res Function(InventorySummaryModel) _then) = _$InventorySummaryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_units') int totalUnits,@JsonKey(name: 'ready_units') int readyUnits,@JsonKey(name: 'maintenance_units') int maintenanceUnits,@JsonKey(name: 'ready_percentage') double readyPercentage,@JsonKey(name: 'maintenance_percentage') double maintenancePercentage,@JsonKey(name: 'total_borrowers') int totalBorrowers,@JsonKey(name: 'active_loans') int activeLoans,@JsonKey(name: 'returned_loans') int returnedLoans,@JsonKey(name: 'overdue_loans') int overdueLoans,@JsonKey(name: 'good_condition_percentage') double goodConditionPercentage,@JsonKey(name: 'punctuality_percentage') double punctualityPercentage
});




}
/// @nodoc
class _$InventorySummaryModelCopyWithImpl<$Res>
    implements $InventorySummaryModelCopyWith<$Res> {
  _$InventorySummaryModelCopyWithImpl(this._self, this._then);

  final InventorySummaryModel _self;
  final $Res Function(InventorySummaryModel) _then;

/// Create a copy of InventorySummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalUnits = null,Object? readyUnits = null,Object? maintenanceUnits = null,Object? readyPercentage = null,Object? maintenancePercentage = null,Object? totalBorrowers = null,Object? activeLoans = null,Object? returnedLoans = null,Object? overdueLoans = null,Object? goodConditionPercentage = null,Object? punctualityPercentage = null,}) {
  return _then(InventorySummaryModel(
totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,readyUnits: null == readyUnits ? _self.readyUnits : readyUnits // ignore: cast_nullable_to_non_nullable
as int,maintenanceUnits: null == maintenanceUnits ? _self.maintenanceUnits : maintenanceUnits // ignore: cast_nullable_to_non_nullable
as int,readyPercentage: null == readyPercentage ? _self.readyPercentage : readyPercentage // ignore: cast_nullable_to_non_nullable
as double,maintenancePercentage: null == maintenancePercentage ? _self.maintenancePercentage : maintenancePercentage // ignore: cast_nullable_to_non_nullable
as double,totalBorrowers: null == totalBorrowers ? _self.totalBorrowers : totalBorrowers // ignore: cast_nullable_to_non_nullable
as int,activeLoans: null == activeLoans ? _self.activeLoans : activeLoans // ignore: cast_nullable_to_non_nullable
as int,returnedLoans: null == returnedLoans ? _self.returnedLoans : returnedLoans // ignore: cast_nullable_to_non_nullable
as int,overdueLoans: null == overdueLoans ? _self.overdueLoans : overdueLoans // ignore: cast_nullable_to_non_nullable
as int,goodConditionPercentage: null == goodConditionPercentage ? _self.goodConditionPercentage : goodConditionPercentage // ignore: cast_nullable_to_non_nullable
as double,punctualityPercentage: null == punctualityPercentage ? _self.punctualityPercentage : punctualityPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySummaryModel].
extension InventorySummaryModelPatterns on InventorySummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _InventorySummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits, @JsonKey(name: 'ready_percentage')  double readyPercentage, @JsonKey(name: 'maintenance_percentage')  double maintenancePercentage, @JsonKey(name: 'total_borrowers')  int totalBorrowers, @JsonKey(name: 'active_loans')  int activeLoans, @JsonKey(name: 'returned_loans')  int returnedLoans, @JsonKey(name: 'overdue_loans')  int overdueLoans, @JsonKey(name: 'good_condition_percentage')  double goodConditionPercentage, @JsonKey(name: 'punctuality_percentage')  double punctualityPercentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySummaryModel() when $default != null:
return $default(_that.totalUnits,_that.readyUnits,_that.maintenanceUnits,_that.readyPercentage,_that.maintenancePercentage,_that.totalBorrowers,_that.activeLoans,_that.returnedLoans,_that.overdueLoans,_that.goodConditionPercentage,_that.punctualityPercentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits, @JsonKey(name: 'ready_percentage')  double readyPercentage, @JsonKey(name: 'maintenance_percentage')  double maintenancePercentage, @JsonKey(name: 'total_borrowers')  int totalBorrowers, @JsonKey(name: 'active_loans')  int activeLoans, @JsonKey(name: 'returned_loans')  int returnedLoans, @JsonKey(name: 'overdue_loans')  int overdueLoans, @JsonKey(name: 'good_condition_percentage')  double goodConditionPercentage, @JsonKey(name: 'punctuality_percentage')  double punctualityPercentage)  $default,) {final _that = this;
switch (_that) {
case _InventorySummaryModel():
return $default(_that.totalUnits,_that.readyUnits,_that.maintenanceUnits,_that.readyPercentage,_that.maintenancePercentage,_that.totalBorrowers,_that.activeLoans,_that.returnedLoans,_that.overdueLoans,_that.goodConditionPercentage,_that.punctualityPercentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits, @JsonKey(name: 'ready_percentage')  double readyPercentage, @JsonKey(name: 'maintenance_percentage')  double maintenancePercentage, @JsonKey(name: 'total_borrowers')  int totalBorrowers, @JsonKey(name: 'active_loans')  int activeLoans, @JsonKey(name: 'returned_loans')  int returnedLoans, @JsonKey(name: 'overdue_loans')  int overdueLoans, @JsonKey(name: 'good_condition_percentage')  double goodConditionPercentage, @JsonKey(name: 'punctuality_percentage')  double punctualityPercentage)?  $default,) {final _that = this;
switch (_that) {
case _InventorySummaryModel() when $default != null:
return $default(_that.totalUnits,_that.readyUnits,_that.maintenanceUnits,_that.readyPercentage,_that.maintenancePercentage,_that.totalBorrowers,_that.activeLoans,_that.returnedLoans,_that.overdueLoans,_that.goodConditionPercentage,_that.punctualityPercentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventorySummaryModel implements InventorySummaryModel {
  const _InventorySummaryModel({@JsonKey(name: 'total_units') required this.totalUnits, @JsonKey(name: 'ready_units') required this.readyUnits, @JsonKey(name: 'maintenance_units') required this.maintenanceUnits, @JsonKey(name: 'ready_percentage') required this.readyPercentage, @JsonKey(name: 'maintenance_percentage') required this.maintenancePercentage, @JsonKey(name: 'total_borrowers') required this.totalBorrowers, @JsonKey(name: 'active_loans') required this.activeLoans, @JsonKey(name: 'returned_loans') required this.returnedLoans, @JsonKey(name: 'overdue_loans') required this.overdueLoans, @JsonKey(name: 'good_condition_percentage') required this.goodConditionPercentage, @JsonKey(name: 'punctuality_percentage') required this.punctualityPercentage});
  factory _InventorySummaryModel.fromJson(Map<String, dynamic> json) => _$InventorySummaryModelFromJson(json);

@override@JsonKey(name: 'total_units') final  int totalUnits;
@override@JsonKey(name: 'ready_units') final  int readyUnits;
@override@JsonKey(name: 'maintenance_units') final  int maintenanceUnits;
@override@JsonKey(name: 'ready_percentage') final  double readyPercentage;
@override@JsonKey(name: 'maintenance_percentage') final  double maintenancePercentage;
@override@JsonKey(name: 'total_borrowers') final  int totalBorrowers;
@override@JsonKey(name: 'active_loans') final  int activeLoans;
@override@JsonKey(name: 'returned_loans') final  int returnedLoans;
@override@JsonKey(name: 'overdue_loans') final  int overdueLoans;
@override@JsonKey(name: 'good_condition_percentage') final  double goodConditionPercentage;
@override@JsonKey(name: 'punctuality_percentage') final  double punctualityPercentage;

/// Create a copy of InventorySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySummaryModelCopyWith<_InventorySummaryModel> get copyWith => __$InventorySummaryModelCopyWithImpl<_InventorySummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventorySummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySummaryModel&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&(identical(other.readyUnits, readyUnits) || other.readyUnits == readyUnits)&&(identical(other.maintenanceUnits, maintenanceUnits) || other.maintenanceUnits == maintenanceUnits)&&(identical(other.readyPercentage, readyPercentage) || other.readyPercentage == readyPercentage)&&(identical(other.maintenancePercentage, maintenancePercentage) || other.maintenancePercentage == maintenancePercentage)&&(identical(other.totalBorrowers, totalBorrowers) || other.totalBorrowers == totalBorrowers)&&(identical(other.activeLoans, activeLoans) || other.activeLoans == activeLoans)&&(identical(other.returnedLoans, returnedLoans) || other.returnedLoans == returnedLoans)&&(identical(other.overdueLoans, overdueLoans) || other.overdueLoans == overdueLoans)&&(identical(other.goodConditionPercentage, goodConditionPercentage) || other.goodConditionPercentage == goodConditionPercentage)&&(identical(other.punctualityPercentage, punctualityPercentage) || other.punctualityPercentage == punctualityPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalUnits,readyUnits,maintenanceUnits,readyPercentage,maintenancePercentage,totalBorrowers,activeLoans,returnedLoans,overdueLoans,goodConditionPercentage,punctualityPercentage);
}

@override
String toString() {
    return 'InventorySummaryModel(totalUnits: $totalUnits, readyUnits: $readyUnits, maintenanceUnits: $maintenanceUnits, readyPercentage: $readyPercentage, maintenancePercentage: $maintenancePercentage, totalBorrowers: $totalBorrowers, activeLoans: $activeLoans, returnedLoans: $returnedLoans, overdueLoans: $overdueLoans, goodConditionPercentage: $goodConditionPercentage, punctualityPercentage: $punctualityPercentage)';
}


}

/// @nodoc
abstract mixin class _$InventorySummaryModelCopyWith<$Res> implements $InventorySummaryModelCopyWith<$Res> {
  factory _$InventorySummaryModelCopyWith(_InventorySummaryModel value, $Res Function(_InventorySummaryModel) _then) = __$InventorySummaryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_units') int totalUnits,@JsonKey(name: 'ready_units') int readyUnits,@JsonKey(name: 'maintenance_units') int maintenanceUnits,@JsonKey(name: 'ready_percentage') double readyPercentage,@JsonKey(name: 'maintenance_percentage') double maintenancePercentage,@JsonKey(name: 'total_borrowers') int totalBorrowers,@JsonKey(name: 'active_loans') int activeLoans,@JsonKey(name: 'returned_loans') int returnedLoans,@JsonKey(name: 'overdue_loans') int overdueLoans,@JsonKey(name: 'good_condition_percentage') double goodConditionPercentage,@JsonKey(name: 'punctuality_percentage') double punctualityPercentage
});




}
/// @nodoc
class __$InventorySummaryModelCopyWithImpl<$Res>
    implements _$InventorySummaryModelCopyWith<$Res> {
  __$InventorySummaryModelCopyWithImpl(this._self, this._then);

  final _InventorySummaryModel _self;
  final $Res Function(_InventorySummaryModel) _then;

/// Create a copy of InventorySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalUnits = null,Object? readyUnits = null,Object? maintenanceUnits = null,Object? readyPercentage = null,Object? maintenancePercentage = null,Object? totalBorrowers = null,Object? activeLoans = null,Object? returnedLoans = null,Object? overdueLoans = null,Object? goodConditionPercentage = null,Object? punctualityPercentage = null,}) {
  return _then(_InventorySummaryModel(
totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,readyUnits: null == readyUnits ? _self.readyUnits : readyUnits // ignore: cast_nullable_to_non_nullable
as int,maintenanceUnits: null == maintenanceUnits ? _self.maintenanceUnits : maintenanceUnits // ignore: cast_nullable_to_non_nullable
as int,readyPercentage: null == readyPercentage ? _self.readyPercentage : readyPercentage // ignore: cast_nullable_to_non_nullable
as double,maintenancePercentage: null == maintenancePercentage ? _self.maintenancePercentage : maintenancePercentage // ignore: cast_nullable_to_non_nullable
as double,totalBorrowers: null == totalBorrowers ? _self.totalBorrowers : totalBorrowers // ignore: cast_nullable_to_non_nullable
as int,activeLoans: null == activeLoans ? _self.activeLoans : activeLoans // ignore: cast_nullable_to_non_nullable
as int,returnedLoans: null == returnedLoans ? _self.returnedLoans : returnedLoans // ignore: cast_nullable_to_non_nullable
as int,overdueLoans: null == overdueLoans ? _self.overdueLoans : overdueLoans // ignore: cast_nullable_to_non_nullable
as int,goodConditionPercentage: null == goodConditionPercentage ? _self.goodConditionPercentage : goodConditionPercentage // ignore: cast_nullable_to_non_nullable
as double,punctualityPercentage: null == punctualityPercentage ? _self.punctualityPercentage : punctualityPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
