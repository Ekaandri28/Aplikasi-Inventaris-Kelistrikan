// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'barang_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BarangResponseModel {

 BarangSummaryModel get summary;@JsonKey(name: 'filter_options') BarangFilterOptionsModel get filterOptions; BarangSearchModel get search; List<BarangModel> get data; List<BarangItemModel> get items;
/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangResponseModelCopyWith<BarangResponseModel> get copyWith => _$BarangResponseModelCopyWithImpl<BarangResponseModel>(this as BarangResponseModel, _$identity);

  /// Serializes this BarangResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangResponseModel&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.filterOptions, _this.filterOptions) || other.filterOptions == _this.filterOptions)&&(identical(other.search, _this.search) || other.search == _this.search)&&const DeepCollectionEquality().equals(other.data, _this.data)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangResponseModel;
  return Object.hash(runtimeType,_this.summary,_this.filterOptions,_this.search,const DeepCollectionEquality().hash(_this.data),const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as BarangResponseModel;
  return 'BarangResponseModel(summary: ${_this.summary}, filterOptions: ${_this.filterOptions}, search: ${_this.search}, data: ${_this.data}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $BarangResponseModelCopyWith<$Res>  {
  factory $BarangResponseModelCopyWith(BarangResponseModel value, $Res Function(BarangResponseModel) _then) = _$BarangResponseModelCopyWithImpl;
@useResult
$Res call({
 BarangSummaryModel summary,@JsonKey(name: 'filter_options') BarangFilterOptionsModel filterOptions, BarangSearchModel search, List<BarangModel> data, List<BarangItemModel> items
});


$BarangSummaryModelCopyWith<$Res> get summary;$BarangFilterOptionsModelCopyWith<$Res> get filterOptions;$BarangSearchModelCopyWith<$Res> get search;

}
/// @nodoc
class _$BarangResponseModelCopyWithImpl<$Res>
    implements $BarangResponseModelCopyWith<$Res> {
  _$BarangResponseModelCopyWithImpl(this._self, this._then);

  final BarangResponseModel _self;
  final $Res Function(BarangResponseModel) _then;

/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? filterOptions = null,Object? search = null,Object? data = null,Object? items = null,}) {
  return _then(BarangResponseModel(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BarangSummaryModel,filterOptions: null == filterOptions ? _self.filterOptions : filterOptions // ignore: cast_nullable_to_non_nullable
as BarangFilterOptionsModel,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as BarangSearchModel,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<BarangModel>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BarangItemModel>,
  ));
}
/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangSummaryModelCopyWith<$Res> get summary {
  
  return $BarangSummaryModelCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangFilterOptionsModelCopyWith<$Res> get filterOptions {
  
  return $BarangFilterOptionsModelCopyWith<$Res>(_self.filterOptions, (value) {
    return _then(_self.copyWith(filterOptions: value));
  });
}/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangSearchModelCopyWith<$Res> get search {
  
  return $BarangSearchModelCopyWith<$Res>(_self.search, (value) {
    return _then(_self.copyWith(search: value));
  });
}
}


/// Adds pattern-matching-related methods to [BarangResponseModel].
extension BarangResponseModelPatterns on BarangResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BarangSummaryModel summary, @JsonKey(name: 'filter_options')  BarangFilterOptionsModel filterOptions,  BarangSearchModel search,  List<BarangModel> data,  List<BarangItemModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangResponseModel() when $default != null:
return $default(_that.summary,_that.filterOptions,_that.search,_that.data,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BarangSummaryModel summary, @JsonKey(name: 'filter_options')  BarangFilterOptionsModel filterOptions,  BarangSearchModel search,  List<BarangModel> data,  List<BarangItemModel> items)  $default,) {final _that = this;
switch (_that) {
case _BarangResponseModel():
return $default(_that.summary,_that.filterOptions,_that.search,_that.data,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BarangSummaryModel summary, @JsonKey(name: 'filter_options')  BarangFilterOptionsModel filterOptions,  BarangSearchModel search,  List<BarangModel> data,  List<BarangItemModel> items)?  $default,) {final _that = this;
switch (_that) {
case _BarangResponseModel() when $default != null:
return $default(_that.summary,_that.filterOptions,_that.search,_that.data,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangResponseModel implements BarangResponseModel {
  const _BarangResponseModel({required this.summary, @JsonKey(name: 'filter_options') required this.filterOptions, required this.search,  List<BarangModel> data = const [],  List<BarangItemModel> items = const []}): _data = data,_items = items;
  factory _BarangResponseModel.fromJson(Map<String, dynamic> json) => _$BarangResponseModelFromJson(json);

@override final  BarangSummaryModel summary;
@override@JsonKey(name: 'filter_options') final  BarangFilterOptionsModel filterOptions;
@override final  BarangSearchModel search;
 final  List<BarangModel> _data;
@override@JsonKey() List<BarangModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

 final  List<BarangItemModel> _items;
@override@JsonKey() List<BarangItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangResponseModelCopyWith<_BarangResponseModel> get copyWith => __$BarangResponseModelCopyWithImpl<_BarangResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangResponseModel&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.filterOptions, filterOptions) || other.filterOptions == filterOptions)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.data, _data)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,summary,filterOptions,search,const DeepCollectionEquality().hash(_data),const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'BarangResponseModel(summary: $summary, filterOptions: $filterOptions, search: $search, data: $data, items: $items)';
}


}

/// @nodoc
abstract mixin class _$BarangResponseModelCopyWith<$Res> implements $BarangResponseModelCopyWith<$Res> {
  factory _$BarangResponseModelCopyWith(_BarangResponseModel value, $Res Function(_BarangResponseModel) _then) = __$BarangResponseModelCopyWithImpl;
@override @useResult
$Res call({
 BarangSummaryModel summary,@JsonKey(name: 'filter_options') BarangFilterOptionsModel filterOptions, BarangSearchModel search, List<BarangModel> data, List<BarangItemModel> items
});


@override $BarangSummaryModelCopyWith<$Res> get summary;@override $BarangFilterOptionsModelCopyWith<$Res> get filterOptions;@override $BarangSearchModelCopyWith<$Res> get search;

}
/// @nodoc
class __$BarangResponseModelCopyWithImpl<$Res>
    implements _$BarangResponseModelCopyWith<$Res> {
  __$BarangResponseModelCopyWithImpl(this._self, this._then);

  final _BarangResponseModel _self;
  final $Res Function(_BarangResponseModel) _then;

/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? filterOptions = null,Object? search = null,Object? data = null,Object? items = null,}) {
  return _then(_BarangResponseModel(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BarangSummaryModel,filterOptions: null == filterOptions ? _self.filterOptions : filterOptions // ignore: cast_nullable_to_non_nullable
as BarangFilterOptionsModel,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as BarangSearchModel,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<BarangModel>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BarangItemModel>,
  ));
}

/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangSummaryModelCopyWith<$Res> get summary {
  
  return $BarangSummaryModelCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangFilterOptionsModelCopyWith<$Res> get filterOptions {
  
  return $BarangFilterOptionsModelCopyWith<$Res>(_self.filterOptions, (value) {
    return _then(_self.copyWith(filterOptions: value));
  });
}/// Create a copy of BarangResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangSearchModelCopyWith<$Res> get search {
  
  return $BarangSearchModelCopyWith<$Res>(_self.search, (value) {
    return _then(_self.copyWith(search: value));
  });
}
}


/// @nodoc
mixin _$BarangSummaryModel {

@JsonKey(name: 'total_units') int get totalUnits;@JsonKey(name: 'ready_units') int get readyUnits;@JsonKey(name: 'borrowed_units') int get borrowedUnits;@JsonKey(name: 'maintenance_units') int get maintenanceUnits;
/// Create a copy of BarangSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangSummaryModelCopyWith<BarangSummaryModel> get copyWith => _$BarangSummaryModelCopyWithImpl<BarangSummaryModel>(this as BarangSummaryModel, _$identity);

  /// Serializes this BarangSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangSummaryModel&&(identical(other.totalUnits, _this.totalUnits) || other.totalUnits == _this.totalUnits)&&(identical(other.readyUnits, _this.readyUnits) || other.readyUnits == _this.readyUnits)&&(identical(other.borrowedUnits, _this.borrowedUnits) || other.borrowedUnits == _this.borrowedUnits)&&(identical(other.maintenanceUnits, _this.maintenanceUnits) || other.maintenanceUnits == _this.maintenanceUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangSummaryModel;
  return Object.hash(runtimeType,_this.totalUnits,_this.readyUnits,_this.borrowedUnits,_this.maintenanceUnits);
}

@override
String toString() {
  final _this = this as BarangSummaryModel;
  return 'BarangSummaryModel(totalUnits: ${_this.totalUnits}, readyUnits: ${_this.readyUnits}, borrowedUnits: ${_this.borrowedUnits}, maintenanceUnits: ${_this.maintenanceUnits})';
}


}

/// @nodoc
abstract mixin class $BarangSummaryModelCopyWith<$Res>  {
  factory $BarangSummaryModelCopyWith(BarangSummaryModel value, $Res Function(BarangSummaryModel) _then) = _$BarangSummaryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_units') int totalUnits,@JsonKey(name: 'ready_units') int readyUnits,@JsonKey(name: 'borrowed_units') int borrowedUnits,@JsonKey(name: 'maintenance_units') int maintenanceUnits
});




}
/// @nodoc
class _$BarangSummaryModelCopyWithImpl<$Res>
    implements $BarangSummaryModelCopyWith<$Res> {
  _$BarangSummaryModelCopyWithImpl(this._self, this._then);

  final BarangSummaryModel _self;
  final $Res Function(BarangSummaryModel) _then;

/// Create a copy of BarangSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalUnits = null,Object? readyUnits = null,Object? borrowedUnits = null,Object? maintenanceUnits = null,}) {
  return _then(BarangSummaryModel(
totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,readyUnits: null == readyUnits ? _self.readyUnits : readyUnits // ignore: cast_nullable_to_non_nullable
as int,borrowedUnits: null == borrowedUnits ? _self.borrowedUnits : borrowedUnits // ignore: cast_nullable_to_non_nullable
as int,maintenanceUnits: null == maintenanceUnits ? _self.maintenanceUnits : maintenanceUnits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangSummaryModel].
extension BarangSummaryModelPatterns on BarangSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'borrowed_units')  int borrowedUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangSummaryModel() when $default != null:
return $default(_that.totalUnits,_that.readyUnits,_that.borrowedUnits,_that.maintenanceUnits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'borrowed_units')  int borrowedUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits)  $default,) {final _that = this;
switch (_that) {
case _BarangSummaryModel():
return $default(_that.totalUnits,_that.readyUnits,_that.borrowedUnits,_that.maintenanceUnits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_units')  int totalUnits, @JsonKey(name: 'ready_units')  int readyUnits, @JsonKey(name: 'borrowed_units')  int borrowedUnits, @JsonKey(name: 'maintenance_units')  int maintenanceUnits)?  $default,) {final _that = this;
switch (_that) {
case _BarangSummaryModel() when $default != null:
return $default(_that.totalUnits,_that.readyUnits,_that.borrowedUnits,_that.maintenanceUnits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangSummaryModel implements BarangSummaryModel {
  const _BarangSummaryModel({@JsonKey(name: 'total_units') required this.totalUnits, @JsonKey(name: 'ready_units') required this.readyUnits, @JsonKey(name: 'borrowed_units') required this.borrowedUnits, @JsonKey(name: 'maintenance_units') required this.maintenanceUnits});
  factory _BarangSummaryModel.fromJson(Map<String, dynamic> json) => _$BarangSummaryModelFromJson(json);

@override@JsonKey(name: 'total_units') final  int totalUnits;
@override@JsonKey(name: 'ready_units') final  int readyUnits;
@override@JsonKey(name: 'borrowed_units') final  int borrowedUnits;
@override@JsonKey(name: 'maintenance_units') final  int maintenanceUnits;

/// Create a copy of BarangSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangSummaryModelCopyWith<_BarangSummaryModel> get copyWith => __$BarangSummaryModelCopyWithImpl<_BarangSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangSummaryModel&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&(identical(other.readyUnits, readyUnits) || other.readyUnits == readyUnits)&&(identical(other.borrowedUnits, borrowedUnits) || other.borrowedUnits == borrowedUnits)&&(identical(other.maintenanceUnits, maintenanceUnits) || other.maintenanceUnits == maintenanceUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalUnits,readyUnits,borrowedUnits,maintenanceUnits);
}

@override
String toString() {
    return 'BarangSummaryModel(totalUnits: $totalUnits, readyUnits: $readyUnits, borrowedUnits: $borrowedUnits, maintenanceUnits: $maintenanceUnits)';
}


}

/// @nodoc
abstract mixin class _$BarangSummaryModelCopyWith<$Res> implements $BarangSummaryModelCopyWith<$Res> {
  factory _$BarangSummaryModelCopyWith(_BarangSummaryModel value, $Res Function(_BarangSummaryModel) _then) = __$BarangSummaryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_units') int totalUnits,@JsonKey(name: 'ready_units') int readyUnits,@JsonKey(name: 'borrowed_units') int borrowedUnits,@JsonKey(name: 'maintenance_units') int maintenanceUnits
});




}
/// @nodoc
class __$BarangSummaryModelCopyWithImpl<$Res>
    implements _$BarangSummaryModelCopyWith<$Res> {
  __$BarangSummaryModelCopyWithImpl(this._self, this._then);

  final _BarangSummaryModel _self;
  final $Res Function(_BarangSummaryModel) _then;

/// Create a copy of BarangSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalUnits = null,Object? readyUnits = null,Object? borrowedUnits = null,Object? maintenanceUnits = null,}) {
  return _then(_BarangSummaryModel(
totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,readyUnits: null == readyUnits ? _self.readyUnits : readyUnits // ignore: cast_nullable_to_non_nullable
as int,borrowedUnits: null == borrowedUnits ? _self.borrowedUnits : borrowedUnits // ignore: cast_nullable_to_non_nullable
as int,maintenanceUnits: null == maintenanceUnits ? _self.maintenanceUnits : maintenanceUnits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BarangFilterOptionsModel {

 List<BarangFilterOptionModel> get status;@JsonKey(name: 'room_name') List<BarangFilterOptionModel> get roomName;
/// Create a copy of BarangFilterOptionsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangFilterOptionsModelCopyWith<BarangFilterOptionsModel> get copyWith => _$BarangFilterOptionsModelCopyWithImpl<BarangFilterOptionsModel>(this as BarangFilterOptionsModel, _$identity);

  /// Serializes this BarangFilterOptionsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangFilterOptionsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangFilterOptionsModel&&const DeepCollectionEquality().equals(other.status, _this.status)&&const DeepCollectionEquality().equals(other.roomName, _this.roomName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangFilterOptionsModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.status),const DeepCollectionEquality().hash(_this.roomName));
}

@override
String toString() {
  final _this = this as BarangFilterOptionsModel;
  return 'BarangFilterOptionsModel(status: ${_this.status}, roomName: ${_this.roomName})';
}


}

/// @nodoc
abstract mixin class $BarangFilterOptionsModelCopyWith<$Res>  {
  factory $BarangFilterOptionsModelCopyWith(BarangFilterOptionsModel value, $Res Function(BarangFilterOptionsModel) _then) = _$BarangFilterOptionsModelCopyWithImpl;
@useResult
$Res call({
 List<BarangFilterOptionModel> status,@JsonKey(name: 'room_name') List<BarangFilterOptionModel> roomName
});




}
/// @nodoc
class _$BarangFilterOptionsModelCopyWithImpl<$Res>
    implements $BarangFilterOptionsModelCopyWith<$Res> {
  _$BarangFilterOptionsModelCopyWithImpl(this._self, this._then);

  final BarangFilterOptionsModel _self;
  final $Res Function(BarangFilterOptionsModel) _then;

/// Create a copy of BarangFilterOptionsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? roomName = null,}) {
  return _then(BarangFilterOptionsModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as List<BarangFilterOptionModel>,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as List<BarangFilterOptionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangFilterOptionsModel].
extension BarangFilterOptionsModelPatterns on BarangFilterOptionsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangFilterOptionsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangFilterOptionsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangFilterOptionsModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangFilterOptionsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangFilterOptionsModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangFilterOptionsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BarangFilterOptionModel> status, @JsonKey(name: 'room_name')  List<BarangFilterOptionModel> roomName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangFilterOptionsModel() when $default != null:
return $default(_that.status,_that.roomName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BarangFilterOptionModel> status, @JsonKey(name: 'room_name')  List<BarangFilterOptionModel> roomName)  $default,) {final _that = this;
switch (_that) {
case _BarangFilterOptionsModel():
return $default(_that.status,_that.roomName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BarangFilterOptionModel> status, @JsonKey(name: 'room_name')  List<BarangFilterOptionModel> roomName)?  $default,) {final _that = this;
switch (_that) {
case _BarangFilterOptionsModel() when $default != null:
return $default(_that.status,_that.roomName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangFilterOptionsModel implements BarangFilterOptionsModel {
  const _BarangFilterOptionsModel({required  List<BarangFilterOptionModel> status, @JsonKey(name: 'room_name') required  List<BarangFilterOptionModel> roomName}): _status = status,_roomName = roomName;
  factory _BarangFilterOptionsModel.fromJson(Map<String, dynamic> json) => _$BarangFilterOptionsModelFromJson(json);

 final  List<BarangFilterOptionModel> _status;
@override List<BarangFilterOptionModel> get status {
  if (_status is EqualUnmodifiableListView) return _status;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_status);
}

 final  List<BarangFilterOptionModel> _roomName;
@override@JsonKey(name: 'room_name') List<BarangFilterOptionModel> get roomName {
  if (_roomName is EqualUnmodifiableListView) return _roomName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roomName);
}


/// Create a copy of BarangFilterOptionsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangFilterOptionsModelCopyWith<_BarangFilterOptionsModel> get copyWith => __$BarangFilterOptionsModelCopyWithImpl<_BarangFilterOptionsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangFilterOptionsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangFilterOptionsModel&&const DeepCollectionEquality().equals(other.status, _status)&&const DeepCollectionEquality().equals(other.roomName, _roomName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_status),const DeepCollectionEquality().hash(_roomName));
}

@override
String toString() {
    return 'BarangFilterOptionsModel(status: $status, roomName: $roomName)';
}


}

/// @nodoc
abstract mixin class _$BarangFilterOptionsModelCopyWith<$Res> implements $BarangFilterOptionsModelCopyWith<$Res> {
  factory _$BarangFilterOptionsModelCopyWith(_BarangFilterOptionsModel value, $Res Function(_BarangFilterOptionsModel) _then) = __$BarangFilterOptionsModelCopyWithImpl;
@override @useResult
$Res call({
 List<BarangFilterOptionModel> status,@JsonKey(name: 'room_name') List<BarangFilterOptionModel> roomName
});




}
/// @nodoc
class __$BarangFilterOptionsModelCopyWithImpl<$Res>
    implements _$BarangFilterOptionsModelCopyWith<$Res> {
  __$BarangFilterOptionsModelCopyWithImpl(this._self, this._then);

  final _BarangFilterOptionsModel _self;
  final $Res Function(_BarangFilterOptionsModel) _then;

/// Create a copy of BarangFilterOptionsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? roomName = null,}) {
  return _then(_BarangFilterOptionsModel(
status: null == status ? _self._status : status // ignore: cast_nullable_to_non_nullable
as List<BarangFilterOptionModel>,roomName: null == roomName ? _self._roomName : roomName // ignore: cast_nullable_to_non_nullable
as List<BarangFilterOptionModel>,
  ));
}


}


/// @nodoc
mixin _$BarangFilterOptionModel {

 String get label; String? get value;
/// Create a copy of BarangFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangFilterOptionModelCopyWith<BarangFilterOptionModel> get copyWith => _$BarangFilterOptionModelCopyWithImpl<BarangFilterOptionModel>(this as BarangFilterOptionModel, _$identity);

  /// Serializes this BarangFilterOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangFilterOptionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangFilterOptionModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangFilterOptionModel;
  return Object.hash(runtimeType,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as BarangFilterOptionModel;
  return 'BarangFilterOptionModel(label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $BarangFilterOptionModelCopyWith<$Res>  {
  factory $BarangFilterOptionModelCopyWith(BarangFilterOptionModel value, $Res Function(BarangFilterOptionModel) _then) = _$BarangFilterOptionModelCopyWithImpl;
@useResult
$Res call({
 String label, String? value
});




}
/// @nodoc
class _$BarangFilterOptionModelCopyWithImpl<$Res>
    implements $BarangFilterOptionModelCopyWith<$Res> {
  _$BarangFilterOptionModelCopyWithImpl(this._self, this._then);

  final BarangFilterOptionModel _self;
  final $Res Function(BarangFilterOptionModel) _then;

/// Create a copy of BarangFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = freezed,}) {
  return _then(BarangFilterOptionModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangFilterOptionModel].
extension BarangFilterOptionModelPatterns on BarangFilterOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangFilterOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangFilterOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangFilterOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangFilterOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangFilterOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangFilterOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangFilterOptionModel() when $default != null:
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String? value)  $default,) {final _that = this;
switch (_that) {
case _BarangFilterOptionModel():
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String? value)?  $default,) {final _that = this;
switch (_that) {
case _BarangFilterOptionModel() when $default != null:
return $default(_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangFilterOptionModel implements BarangFilterOptionModel {
  const _BarangFilterOptionModel({required this.label, this.value});
  factory _BarangFilterOptionModel.fromJson(Map<String, dynamic> json) => _$BarangFilterOptionModelFromJson(json);

@override final  String label;
@override final  String? value;

/// Create a copy of BarangFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangFilterOptionModelCopyWith<_BarangFilterOptionModel> get copyWith => __$BarangFilterOptionModelCopyWithImpl<_BarangFilterOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangFilterOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangFilterOptionModel&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value);
}

@override
String toString() {
    return 'BarangFilterOptionModel(label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$BarangFilterOptionModelCopyWith<$Res> implements $BarangFilterOptionModelCopyWith<$Res> {
  factory _$BarangFilterOptionModelCopyWith(_BarangFilterOptionModel value, $Res Function(_BarangFilterOptionModel) _then) = __$BarangFilterOptionModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String? value
});




}
/// @nodoc
class __$BarangFilterOptionModelCopyWithImpl<$Res>
    implements _$BarangFilterOptionModelCopyWith<$Res> {
  __$BarangFilterOptionModelCopyWithImpl(this._self, this._then);

  final _BarangFilterOptionModel _self;
  final $Res Function(_BarangFilterOptionModel) _then;

/// Create a copy of BarangFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = freezed,}) {
  return _then(_BarangFilterOptionModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BarangSearchModel {

 String get query;@JsonKey(name: 'search_fields') List<String> get searchFields;
/// Create a copy of BarangSearchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangSearchModelCopyWith<BarangSearchModel> get copyWith => _$BarangSearchModelCopyWithImpl<BarangSearchModel>(this as BarangSearchModel, _$identity);

  /// Serializes this BarangSearchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangSearchModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangSearchModel&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.searchFields, _this.searchFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangSearchModel;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.searchFields));
}

@override
String toString() {
  final _this = this as BarangSearchModel;
  return 'BarangSearchModel(query: ${_this.query}, searchFields: ${_this.searchFields})';
}


}

/// @nodoc
abstract mixin class $BarangSearchModelCopyWith<$Res>  {
  factory $BarangSearchModelCopyWith(BarangSearchModel value, $Res Function(BarangSearchModel) _then) = _$BarangSearchModelCopyWithImpl;
@useResult
$Res call({
 String query,@JsonKey(name: 'search_fields') List<String> searchFields
});




}
/// @nodoc
class _$BarangSearchModelCopyWithImpl<$Res>
    implements $BarangSearchModelCopyWith<$Res> {
  _$BarangSearchModelCopyWithImpl(this._self, this._then);

  final BarangSearchModel _self;
  final $Res Function(BarangSearchModel) _then;

/// Create a copy of BarangSearchModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? searchFields = null,}) {
  return _then(BarangSearchModel(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,searchFields: null == searchFields ? _self.searchFields : searchFields // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangSearchModel].
extension BarangSearchModelPatterns on BarangSearchModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangSearchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangSearchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangSearchModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangSearchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangSearchModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangSearchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query, @JsonKey(name: 'search_fields')  List<String> searchFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangSearchModel() when $default != null:
return $default(_that.query,_that.searchFields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query, @JsonKey(name: 'search_fields')  List<String> searchFields)  $default,) {final _that = this;
switch (_that) {
case _BarangSearchModel():
return $default(_that.query,_that.searchFields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query, @JsonKey(name: 'search_fields')  List<String> searchFields)?  $default,) {final _that = this;
switch (_that) {
case _BarangSearchModel() when $default != null:
return $default(_that.query,_that.searchFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangSearchModel implements BarangSearchModel {
  const _BarangSearchModel({required this.query, @JsonKey(name: 'search_fields') required  List<String> searchFields}): _searchFields = searchFields;
  factory _BarangSearchModel.fromJson(Map<String, dynamic> json) => _$BarangSearchModelFromJson(json);

@override final  String query;
 final  List<String> _searchFields;
@override@JsonKey(name: 'search_fields') List<String> get searchFields {
  if (_searchFields is EqualUnmodifiableListView) return _searchFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchFields);
}


/// Create a copy of BarangSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangSearchModelCopyWith<_BarangSearchModel> get copyWith => __$BarangSearchModelCopyWithImpl<_BarangSearchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangSearchModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangSearchModel&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.searchFields, _searchFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_searchFields));
}

@override
String toString() {
    return 'BarangSearchModel(query: $query, searchFields: $searchFields)';
}


}

/// @nodoc
abstract mixin class _$BarangSearchModelCopyWith<$Res> implements $BarangSearchModelCopyWith<$Res> {
  factory _$BarangSearchModelCopyWith(_BarangSearchModel value, $Res Function(_BarangSearchModel) _then) = __$BarangSearchModelCopyWithImpl;
@override @useResult
$Res call({
 String query,@JsonKey(name: 'search_fields') List<String> searchFields
});




}
/// @nodoc
class __$BarangSearchModelCopyWithImpl<$Res>
    implements _$BarangSearchModelCopyWith<$Res> {
  __$BarangSearchModelCopyWithImpl(this._self, this._then);

  final _BarangSearchModel _self;
  final $Res Function(_BarangSearchModel) _then;

/// Create a copy of BarangSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? searchFields = null,}) {
  return _then(_BarangSearchModel(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,searchFields: null == searchFields ? _self._searchFields : searchFields // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BarangModel {

@JsonKey(name: 'item_code') String get itemCode;@JsonKey(name: 'item_name') String get itemName; String get brand; String get model;@JsonKey(name: 'room_name') String get roomName;@JsonKey(name: 'cabinet_name') String get cabinetName;@JsonKey(name: 'location_in_room') String get locationInRoom; List<BarangUnitModel> get units;
/// Create a copy of BarangModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangModelCopyWith<BarangModel> get copyWith => _$BarangModelCopyWithImpl<BarangModel>(this as BarangModel, _$identity);

  /// Serializes this BarangModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangModel&&(identical(other.itemCode, _this.itemCode) || other.itemCode == _this.itemCode)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.cabinetName, _this.cabinetName) || other.cabinetName == _this.cabinetName)&&(identical(other.locationInRoom, _this.locationInRoom) || other.locationInRoom == _this.locationInRoom)&&const DeepCollectionEquality().equals(other.units, _this.units));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangModel;
  return Object.hash(runtimeType,_this.itemCode,_this.itemName,_this.brand,_this.model,_this.roomName,_this.cabinetName,_this.locationInRoom,const DeepCollectionEquality().hash(_this.units));
}

@override
String toString() {
  final _this = this as BarangModel;
  return 'BarangModel(itemCode: ${_this.itemCode}, itemName: ${_this.itemName}, brand: ${_this.brand}, model: ${_this.model}, roomName: ${_this.roomName}, cabinetName: ${_this.cabinetName}, locationInRoom: ${_this.locationInRoom}, units: ${_this.units})';
}


}

/// @nodoc
abstract mixin class $BarangModelCopyWith<$Res>  {
  factory $BarangModelCopyWith(BarangModel value, $Res Function(BarangModel) _then) = _$BarangModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, String brand, String model,@JsonKey(name: 'room_name') String roomName,@JsonKey(name: 'cabinet_name') String cabinetName,@JsonKey(name: 'location_in_room') String locationInRoom, List<BarangUnitModel> units
});




}
/// @nodoc
class _$BarangModelCopyWithImpl<$Res>
    implements $BarangModelCopyWith<$Res> {
  _$BarangModelCopyWithImpl(this._self, this._then);

  final BarangModel _self;
  final $Res Function(BarangModel) _then;

/// Create a copy of BarangModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = null,Object? itemName = null,Object? brand = null,Object? model = null,Object? roomName = null,Object? cabinetName = null,Object? locationInRoom = null,Object? units = null,}) {
  return _then(BarangModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,cabinetName: null == cabinetName ? _self.cabinetName : cabinetName // ignore: cast_nullable_to_non_nullable
as String,locationInRoom: null == locationInRoom ? _self.locationInRoom : locationInRoom // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as List<BarangUnitModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangModel].
extension BarangModelPatterns on BarangModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom,  List<BarangUnitModel> units)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.roomName,_that.cabinetName,_that.locationInRoom,_that.units);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom,  List<BarangUnitModel> units)  $default,) {final _that = this;
switch (_that) {
case _BarangModel():
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.roomName,_that.cabinetName,_that.locationInRoom,_that.units);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  String brand,  String model, @JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom,  List<BarangUnitModel> units)?  $default,) {final _that = this;
switch (_that) {
case _BarangModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.brand,_that.model,_that.roomName,_that.cabinetName,_that.locationInRoom,_that.units);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangModel implements BarangModel {
  const _BarangModel({@JsonKey(name: 'item_code') required this.itemCode, @JsonKey(name: 'item_name') required this.itemName, required this.brand, required this.model, @JsonKey(name: 'room_name') required this.roomName, @JsonKey(name: 'cabinet_name') required this.cabinetName, @JsonKey(name: 'location_in_room') required this.locationInRoom,  List<BarangUnitModel> units = const []}): _units = units;
  factory _BarangModel.fromJson(Map<String, dynamic> json) => _$BarangModelFromJson(json);

@override@JsonKey(name: 'item_code') final  String itemCode;
@override@JsonKey(name: 'item_name') final  String itemName;
@override final  String brand;
@override final  String model;
@override@JsonKey(name: 'room_name') final  String roomName;
@override@JsonKey(name: 'cabinet_name') final  String cabinetName;
@override@JsonKey(name: 'location_in_room') final  String locationInRoom;
 final  List<BarangUnitModel> _units;
@override@JsonKey() List<BarangUnitModel> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}


/// Create a copy of BarangModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangModelCopyWith<_BarangModel> get copyWith => __$BarangModelCopyWithImpl<_BarangModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangModel&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.cabinetName, cabinetName) || other.cabinetName == cabinetName)&&(identical(other.locationInRoom, locationInRoom) || other.locationInRoom == locationInRoom)&&const DeepCollectionEquality().equals(other.units, _units));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemCode,itemName,brand,model,roomName,cabinetName,locationInRoom,const DeepCollectionEquality().hash(_units));
}

@override
String toString() {
    return 'BarangModel(itemCode: $itemCode, itemName: $itemName, brand: $brand, model: $model, roomName: $roomName, cabinetName: $cabinetName, locationInRoom: $locationInRoom, units: $units)';
}


}

/// @nodoc
abstract mixin class _$BarangModelCopyWith<$Res> implements $BarangModelCopyWith<$Res> {
  factory _$BarangModelCopyWith(_BarangModel value, $Res Function(_BarangModel) _then) = __$BarangModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, String brand, String model,@JsonKey(name: 'room_name') String roomName,@JsonKey(name: 'cabinet_name') String cabinetName,@JsonKey(name: 'location_in_room') String locationInRoom, List<BarangUnitModel> units
});




}
/// @nodoc
class __$BarangModelCopyWithImpl<$Res>
    implements _$BarangModelCopyWith<$Res> {
  __$BarangModelCopyWithImpl(this._self, this._then);

  final _BarangModel _self;
  final $Res Function(_BarangModel) _then;

/// Create a copy of BarangModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = null,Object? itemName = null,Object? brand = null,Object? model = null,Object? roomName = null,Object? cabinetName = null,Object? locationInRoom = null,Object? units = null,}) {
  return _then(_BarangModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,cabinetName: null == cabinetName ? _self.cabinetName : cabinetName // ignore: cast_nullable_to_non_nullable
as String,locationInRoom: null == locationInRoom ? _self.locationInRoom : locationInRoom // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<BarangUnitModel>,
  ));
}


}


/// @nodoc
mixin _$BarangUnitModel {

@JsonKey(name: 'unit_number') int get unitNumber;@JsonKey(name: 'id_equipment') String get idEquipment;@JsonKey(name: 'serial_number') String get serialNumber;@JsonKey(name: 'asset_tag') String get assetTag; String get status;
/// Create a copy of BarangUnitModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangUnitModelCopyWith<BarangUnitModel> get copyWith => _$BarangUnitModelCopyWithImpl<BarangUnitModel>(this as BarangUnitModel, _$identity);

  /// Serializes this BarangUnitModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangUnitModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangUnitModel&&(identical(other.unitNumber, _this.unitNumber) || other.unitNumber == _this.unitNumber)&&(identical(other.idEquipment, _this.idEquipment) || other.idEquipment == _this.idEquipment)&&(identical(other.serialNumber, _this.serialNumber) || other.serialNumber == _this.serialNumber)&&(identical(other.assetTag, _this.assetTag) || other.assetTag == _this.assetTag)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangUnitModel;
  return Object.hash(runtimeType,_this.unitNumber,_this.idEquipment,_this.serialNumber,_this.assetTag,_this.status);
}

@override
String toString() {
  final _this = this as BarangUnitModel;
  return 'BarangUnitModel(unitNumber: ${_this.unitNumber}, idEquipment: ${_this.idEquipment}, serialNumber: ${_this.serialNumber}, assetTag: ${_this.assetTag}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $BarangUnitModelCopyWith<$Res>  {
  factory $BarangUnitModelCopyWith(BarangUnitModel value, $Res Function(BarangUnitModel) _then) = _$BarangUnitModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'unit_number') int unitNumber,@JsonKey(name: 'id_equipment') String idEquipment,@JsonKey(name: 'serial_number') String serialNumber,@JsonKey(name: 'asset_tag') String assetTag, String status
});




}
/// @nodoc
class _$BarangUnitModelCopyWithImpl<$Res>
    implements $BarangUnitModelCopyWith<$Res> {
  _$BarangUnitModelCopyWithImpl(this._self, this._then);

  final BarangUnitModel _self;
  final $Res Function(BarangUnitModel) _then;

/// Create a copy of BarangUnitModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unitNumber = null,Object? idEquipment = null,Object? serialNumber = null,Object? assetTag = null,Object? status = null,}) {
  return _then(BarangUnitModel(
unitNumber: null == unitNumber ? _self.unitNumber : unitNumber // ignore: cast_nullable_to_non_nullable
as int,idEquipment: null == idEquipment ? _self.idEquipment : idEquipment // ignore: cast_nullable_to_non_nullable
as String,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,assetTag: null == assetTag ? _self.assetTag : assetTag // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangUnitModel].
extension BarangUnitModelPatterns on BarangUnitModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangUnitModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangUnitModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangUnitModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangUnitModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangUnitModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangUnitModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'unit_number')  int unitNumber, @JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'asset_tag')  String assetTag,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangUnitModel() when $default != null:
return $default(_that.unitNumber,_that.idEquipment,_that.serialNumber,_that.assetTag,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'unit_number')  int unitNumber, @JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'asset_tag')  String assetTag,  String status)  $default,) {final _that = this;
switch (_that) {
case _BarangUnitModel():
return $default(_that.unitNumber,_that.idEquipment,_that.serialNumber,_that.assetTag,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'unit_number')  int unitNumber, @JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'serial_number')  String serialNumber, @JsonKey(name: 'asset_tag')  String assetTag,  String status)?  $default,) {final _that = this;
switch (_that) {
case _BarangUnitModel() when $default != null:
return $default(_that.unitNumber,_that.idEquipment,_that.serialNumber,_that.assetTag,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangUnitModel implements BarangUnitModel {
  const _BarangUnitModel({@JsonKey(name: 'unit_number') required this.unitNumber, @JsonKey(name: 'id_equipment') required this.idEquipment, @JsonKey(name: 'serial_number') required this.serialNumber, @JsonKey(name: 'asset_tag') required this.assetTag, required this.status});
  factory _BarangUnitModel.fromJson(Map<String, dynamic> json) => _$BarangUnitModelFromJson(json);

@override@JsonKey(name: 'unit_number') final  int unitNumber;
@override@JsonKey(name: 'id_equipment') final  String idEquipment;
@override@JsonKey(name: 'serial_number') final  String serialNumber;
@override@JsonKey(name: 'asset_tag') final  String assetTag;
@override final  String status;

/// Create a copy of BarangUnitModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangUnitModelCopyWith<_BarangUnitModel> get copyWith => __$BarangUnitModelCopyWithImpl<_BarangUnitModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangUnitModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangUnitModel&&(identical(other.unitNumber, unitNumber) || other.unitNumber == unitNumber)&&(identical(other.idEquipment, idEquipment) || other.idEquipment == idEquipment)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.assetTag, assetTag) || other.assetTag == assetTag)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unitNumber,idEquipment,serialNumber,assetTag,status);
}

@override
String toString() {
    return 'BarangUnitModel(unitNumber: $unitNumber, idEquipment: $idEquipment, serialNumber: $serialNumber, assetTag: $assetTag, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BarangUnitModelCopyWith<$Res> implements $BarangUnitModelCopyWith<$Res> {
  factory _$BarangUnitModelCopyWith(_BarangUnitModel value, $Res Function(_BarangUnitModel) _then) = __$BarangUnitModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'unit_number') int unitNumber,@JsonKey(name: 'id_equipment') String idEquipment,@JsonKey(name: 'serial_number') String serialNumber,@JsonKey(name: 'asset_tag') String assetTag, String status
});




}
/// @nodoc
class __$BarangUnitModelCopyWithImpl<$Res>
    implements _$BarangUnitModelCopyWith<$Res> {
  __$BarangUnitModelCopyWithImpl(this._self, this._then);

  final _BarangUnitModel _self;
  final $Res Function(_BarangUnitModel) _then;

/// Create a copy of BarangUnitModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unitNumber = null,Object? idEquipment = null,Object? serialNumber = null,Object? assetTag = null,Object? status = null,}) {
  return _then(_BarangUnitModel(
unitNumber: null == unitNumber ? _self.unitNumber : unitNumber // ignore: cast_nullable_to_non_nullable
as int,idEquipment: null == idEquipment ? _self.idEquipment : idEquipment // ignore: cast_nullable_to_non_nullable
as String,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,assetTag: null == assetTag ? _self.assetTag : assetTag // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BarangItemModel {

@JsonKey(name: 'id_equipment') String get idEquipment;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'image_url') String? get imageUrl; String get status; BarangLocationModel get location; List<BarangSpecificationModel> get specifications;@JsonKey(name: 'active_loan') Map<String, dynamic>? get activeLoan;
/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangItemModelCopyWith<BarangItemModel> get copyWith => _$BarangItemModelCopyWithImpl<BarangItemModel>(this as BarangItemModel, _$identity);

  /// Serializes this BarangItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangItemModel&&(identical(other.idEquipment, _this.idEquipment) || other.idEquipment == _this.idEquipment)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.specifications, _this.specifications)&&const DeepCollectionEquality().equals(other.activeLoan, _this.activeLoan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangItemModel;
  return Object.hash(runtimeType,_this.idEquipment,_this.itemName,_this.imageUrl,_this.status,_this.location,const DeepCollectionEquality().hash(_this.specifications),const DeepCollectionEquality().hash(_this.activeLoan));
}

@override
String toString() {
  final _this = this as BarangItemModel;
  return 'BarangItemModel(idEquipment: ${_this.idEquipment}, itemName: ${_this.itemName}, imageUrl: ${_this.imageUrl}, status: ${_this.status}, location: ${_this.location}, specifications: ${_this.specifications}, activeLoan: ${_this.activeLoan})';
}


}

/// @nodoc
abstract mixin class $BarangItemModelCopyWith<$Res>  {
  factory $BarangItemModelCopyWith(BarangItemModel value, $Res Function(BarangItemModel) _then) = _$BarangItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_equipment') String idEquipment,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_url') String? imageUrl, String status, BarangLocationModel location, List<BarangSpecificationModel> specifications,@JsonKey(name: 'active_loan') Map<String, dynamic>? activeLoan
});


$BarangLocationModelCopyWith<$Res> get location;

}
/// @nodoc
class _$BarangItemModelCopyWithImpl<$Res>
    implements $BarangItemModelCopyWith<$Res> {
  _$BarangItemModelCopyWithImpl(this._self, this._then);

  final BarangItemModel _self;
  final $Res Function(BarangItemModel) _then;

/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idEquipment = null,Object? itemName = null,Object? imageUrl = freezed,Object? status = null,Object? location = null,Object? specifications = null,Object? activeLoan = freezed,}) {
  return _then(BarangItemModel(
idEquipment: null == idEquipment ? _self.idEquipment : idEquipment // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as BarangLocationModel,specifications: null == specifications ? _self.specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<BarangSpecificationModel>,activeLoan: freezed == activeLoan ? _self.activeLoan : activeLoan // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangLocationModelCopyWith<$Res> get location {
  
  return $BarangLocationModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [BarangItemModel].
extension BarangItemModelPatterns on BarangItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangItemModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl,  String status,  BarangLocationModel location,  List<BarangSpecificationModel> specifications, @JsonKey(name: 'active_loan')  Map<String, dynamic>? activeLoan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangItemModel() when $default != null:
return $default(_that.idEquipment,_that.itemName,_that.imageUrl,_that.status,_that.location,_that.specifications,_that.activeLoan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl,  String status,  BarangLocationModel location,  List<BarangSpecificationModel> specifications, @JsonKey(name: 'active_loan')  Map<String, dynamic>? activeLoan)  $default,) {final _that = this;
switch (_that) {
case _BarangItemModel():
return $default(_that.idEquipment,_that.itemName,_that.imageUrl,_that.status,_that.location,_that.specifications,_that.activeLoan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_equipment')  String idEquipment, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl,  String status,  BarangLocationModel location,  List<BarangSpecificationModel> specifications, @JsonKey(name: 'active_loan')  Map<String, dynamic>? activeLoan)?  $default,) {final _that = this;
switch (_that) {
case _BarangItemModel() when $default != null:
return $default(_that.idEquipment,_that.itemName,_that.imageUrl,_that.status,_that.location,_that.specifications,_that.activeLoan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangItemModel implements BarangItemModel {
  const _BarangItemModel({@JsonKey(name: 'id_equipment') required this.idEquipment, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'image_url') this.imageUrl, required this.status, required this.location,  List<BarangSpecificationModel> specifications = const [], @JsonKey(name: 'active_loan')  Map<String, dynamic>? activeLoan}): _specifications = specifications,_activeLoan = activeLoan;
  factory _BarangItemModel.fromJson(Map<String, dynamic> json) => _$BarangItemModelFromJson(json);

@override@JsonKey(name: 'id_equipment') final  String idEquipment;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  String status;
@override final  BarangLocationModel location;
 final  List<BarangSpecificationModel> _specifications;
@override@JsonKey() List<BarangSpecificationModel> get specifications {
  if (_specifications is EqualUnmodifiableListView) return _specifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specifications);
}

 final  Map<String, dynamic>? _activeLoan;
@override@JsonKey(name: 'active_loan') Map<String, dynamic>? get activeLoan {
  final value = _activeLoan;
  if (value == null) return null;
  if (_activeLoan is EqualUnmodifiableMapView) return _activeLoan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangItemModelCopyWith<_BarangItemModel> get copyWith => __$BarangItemModelCopyWithImpl<_BarangItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangItemModel&&(identical(other.idEquipment, idEquipment) || other.idEquipment == idEquipment)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.specifications, _specifications)&&const DeepCollectionEquality().equals(other.activeLoan, _activeLoan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,idEquipment,itemName,imageUrl,status,location,const DeepCollectionEquality().hash(_specifications),const DeepCollectionEquality().hash(_activeLoan));
}

@override
String toString() {
    return 'BarangItemModel(idEquipment: $idEquipment, itemName: $itemName, imageUrl: $imageUrl, status: $status, location: $location, specifications: $specifications, activeLoan: $activeLoan)';
}


}

/// @nodoc
abstract mixin class _$BarangItemModelCopyWith<$Res> implements $BarangItemModelCopyWith<$Res> {
  factory _$BarangItemModelCopyWith(_BarangItemModel value, $Res Function(_BarangItemModel) _then) = __$BarangItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_equipment') String idEquipment,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_url') String? imageUrl, String status, BarangLocationModel location, List<BarangSpecificationModel> specifications,@JsonKey(name: 'active_loan') Map<String, dynamic>? activeLoan
});


@override $BarangLocationModelCopyWith<$Res> get location;

}
/// @nodoc
class __$BarangItemModelCopyWithImpl<$Res>
    implements _$BarangItemModelCopyWith<$Res> {
  __$BarangItemModelCopyWithImpl(this._self, this._then);

  final _BarangItemModel _self;
  final $Res Function(_BarangItemModel) _then;

/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idEquipment = null,Object? itemName = null,Object? imageUrl = freezed,Object? status = null,Object? location = null,Object? specifications = null,Object? activeLoan = freezed,}) {
  return _then(_BarangItemModel(
idEquipment: null == idEquipment ? _self.idEquipment : idEquipment // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as BarangLocationModel,specifications: null == specifications ? _self._specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<BarangSpecificationModel>,activeLoan: freezed == activeLoan ? _self._activeLoan : activeLoan // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of BarangItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BarangLocationModelCopyWith<$Res> get location {
  
  return $BarangLocationModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$BarangLocationModel {

@JsonKey(name: 'room_name') String get roomName;@JsonKey(name: 'cabinet_name') String get cabinetName;@JsonKey(name: 'location_in_room') String get locationInRoom;
/// Create a copy of BarangLocationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangLocationModelCopyWith<BarangLocationModel> get copyWith => _$BarangLocationModelCopyWithImpl<BarangLocationModel>(this as BarangLocationModel, _$identity);

  /// Serializes this BarangLocationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangLocationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangLocationModel&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.cabinetName, _this.cabinetName) || other.cabinetName == _this.cabinetName)&&(identical(other.locationInRoom, _this.locationInRoom) || other.locationInRoom == _this.locationInRoom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangLocationModel;
  return Object.hash(runtimeType,_this.roomName,_this.cabinetName,_this.locationInRoom);
}

@override
String toString() {
  final _this = this as BarangLocationModel;
  return 'BarangLocationModel(roomName: ${_this.roomName}, cabinetName: ${_this.cabinetName}, locationInRoom: ${_this.locationInRoom})';
}


}

/// @nodoc
abstract mixin class $BarangLocationModelCopyWith<$Res>  {
  factory $BarangLocationModelCopyWith(BarangLocationModel value, $Res Function(BarangLocationModel) _then) = _$BarangLocationModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'room_name') String roomName,@JsonKey(name: 'cabinet_name') String cabinetName,@JsonKey(name: 'location_in_room') String locationInRoom
});




}
/// @nodoc
class _$BarangLocationModelCopyWithImpl<$Res>
    implements $BarangLocationModelCopyWith<$Res> {
  _$BarangLocationModelCopyWithImpl(this._self, this._then);

  final BarangLocationModel _self;
  final $Res Function(BarangLocationModel) _then;

/// Create a copy of BarangLocationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roomName = null,Object? cabinetName = null,Object? locationInRoom = null,}) {
  return _then(BarangLocationModel(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,cabinetName: null == cabinetName ? _self.cabinetName : cabinetName // ignore: cast_nullable_to_non_nullable
as String,locationInRoom: null == locationInRoom ? _self.locationInRoom : locationInRoom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangLocationModel].
extension BarangLocationModelPatterns on BarangLocationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangLocationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangLocationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangLocationModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangLocationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangLocationModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangLocationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangLocationModel() when $default != null:
return $default(_that.roomName,_that.cabinetName,_that.locationInRoom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom)  $default,) {final _that = this;
switch (_that) {
case _BarangLocationModel():
return $default(_that.roomName,_that.cabinetName,_that.locationInRoom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'room_name')  String roomName, @JsonKey(name: 'cabinet_name')  String cabinetName, @JsonKey(name: 'location_in_room')  String locationInRoom)?  $default,) {final _that = this;
switch (_that) {
case _BarangLocationModel() when $default != null:
return $default(_that.roomName,_that.cabinetName,_that.locationInRoom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangLocationModel implements BarangLocationModel {
  const _BarangLocationModel({@JsonKey(name: 'room_name') required this.roomName, @JsonKey(name: 'cabinet_name') required this.cabinetName, @JsonKey(name: 'location_in_room') required this.locationInRoom});
  factory _BarangLocationModel.fromJson(Map<String, dynamic> json) => _$BarangLocationModelFromJson(json);

@override@JsonKey(name: 'room_name') final  String roomName;
@override@JsonKey(name: 'cabinet_name') final  String cabinetName;
@override@JsonKey(name: 'location_in_room') final  String locationInRoom;

/// Create a copy of BarangLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangLocationModelCopyWith<_BarangLocationModel> get copyWith => __$BarangLocationModelCopyWithImpl<_BarangLocationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangLocationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangLocationModel&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.cabinetName, cabinetName) || other.cabinetName == cabinetName)&&(identical(other.locationInRoom, locationInRoom) || other.locationInRoom == locationInRoom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roomName,cabinetName,locationInRoom);
}

@override
String toString() {
    return 'BarangLocationModel(roomName: $roomName, cabinetName: $cabinetName, locationInRoom: $locationInRoom)';
}


}

/// @nodoc
abstract mixin class _$BarangLocationModelCopyWith<$Res> implements $BarangLocationModelCopyWith<$Res> {
  factory _$BarangLocationModelCopyWith(_BarangLocationModel value, $Res Function(_BarangLocationModel) _then) = __$BarangLocationModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'room_name') String roomName,@JsonKey(name: 'cabinet_name') String cabinetName,@JsonKey(name: 'location_in_room') String locationInRoom
});




}
/// @nodoc
class __$BarangLocationModelCopyWithImpl<$Res>
    implements _$BarangLocationModelCopyWith<$Res> {
  __$BarangLocationModelCopyWithImpl(this._self, this._then);

  final _BarangLocationModel _self;
  final $Res Function(_BarangLocationModel) _then;

/// Create a copy of BarangLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roomName = null,Object? cabinetName = null,Object? locationInRoom = null,}) {
  return _then(_BarangLocationModel(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,cabinetName: null == cabinetName ? _self.cabinetName : cabinetName // ignore: cast_nullable_to_non_nullable
as String,locationInRoom: null == locationInRoom ? _self.locationInRoom : locationInRoom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BarangSpecificationModel {

 String get label; String get value;
/// Create a copy of BarangSpecificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangSpecificationModelCopyWith<BarangSpecificationModel> get copyWith => _$BarangSpecificationModelCopyWithImpl<BarangSpecificationModel>(this as BarangSpecificationModel, _$identity);

  /// Serializes this BarangSpecificationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangSpecificationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangSpecificationModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangSpecificationModel;
  return Object.hash(runtimeType,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as BarangSpecificationModel;
  return 'BarangSpecificationModel(label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $BarangSpecificationModelCopyWith<$Res>  {
  factory $BarangSpecificationModelCopyWith(BarangSpecificationModel value, $Res Function(BarangSpecificationModel) _then) = _$BarangSpecificationModelCopyWithImpl;
@useResult
$Res call({
 String label, String value
});




}
/// @nodoc
class _$BarangSpecificationModelCopyWithImpl<$Res>
    implements $BarangSpecificationModelCopyWith<$Res> {
  _$BarangSpecificationModelCopyWithImpl(this._self, this._then);

  final BarangSpecificationModel _self;
  final $Res Function(BarangSpecificationModel) _then;

/// Create a copy of BarangSpecificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,}) {
  return _then(BarangSpecificationModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BarangSpecificationModel].
extension BarangSpecificationModelPatterns on BarangSpecificationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangSpecificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangSpecificationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangSpecificationModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangSpecificationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangSpecificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangSpecificationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangSpecificationModel() when $default != null:
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value)  $default,) {final _that = this;
switch (_that) {
case _BarangSpecificationModel():
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value)?  $default,) {final _that = this;
switch (_that) {
case _BarangSpecificationModel() when $default != null:
return $default(_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangSpecificationModel implements BarangSpecificationModel {
  const _BarangSpecificationModel({required this.label, required this.value});
  factory _BarangSpecificationModel.fromJson(Map<String, dynamic> json) => _$BarangSpecificationModelFromJson(json);

@override final  String label;
@override final  String value;

/// Create a copy of BarangSpecificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangSpecificationModelCopyWith<_BarangSpecificationModel> get copyWith => __$BarangSpecificationModelCopyWithImpl<_BarangSpecificationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangSpecificationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangSpecificationModel&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value);
}

@override
String toString() {
    return 'BarangSpecificationModel(label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$BarangSpecificationModelCopyWith<$Res> implements $BarangSpecificationModelCopyWith<$Res> {
  factory _$BarangSpecificationModelCopyWith(_BarangSpecificationModel value, $Res Function(_BarangSpecificationModel) _then) = __$BarangSpecificationModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String value
});




}
/// @nodoc
class __$BarangSpecificationModelCopyWithImpl<$Res>
    implements _$BarangSpecificationModelCopyWith<$Res> {
  __$BarangSpecificationModelCopyWithImpl(this._self, this._then);

  final _BarangSpecificationModel _self;
  final $Res Function(_BarangSpecificationModel) _then;

/// Create a copy of BarangSpecificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,}) {
  return _then(_BarangSpecificationModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
