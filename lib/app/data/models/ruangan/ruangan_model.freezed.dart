// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ruangan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuanganResponseModel {

 RuanganSearchModel get search;@JsonKey(name: 'total_units') int get totalUnits; List<RuanganModel> get data; RuanganFilterConfigModel get filters;
/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganResponseModelCopyWith<RuanganResponseModel> get copyWith => _$RuanganResponseModelCopyWithImpl<RuanganResponseModel>(this as RuanganResponseModel, _$identity);

  /// Serializes this RuanganResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganResponseModel&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.totalUnits, _this.totalUnits) || other.totalUnits == _this.totalUnits)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.filters, _this.filters) || other.filters == _this.filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganResponseModel;
  return Object.hash(runtimeType,_this.search,_this.totalUnits,const DeepCollectionEquality().hash(_this.data),_this.filters);
}

@override
String toString() {
  final _this = this as RuanganResponseModel;
  return 'RuanganResponseModel(search: ${_this.search}, totalUnits: ${_this.totalUnits}, data: ${_this.data}, filters: ${_this.filters})';
}


}

/// @nodoc
abstract mixin class $RuanganResponseModelCopyWith<$Res>  {
  factory $RuanganResponseModelCopyWith(RuanganResponseModel value, $Res Function(RuanganResponseModel) _then) = _$RuanganResponseModelCopyWithImpl;
@useResult
$Res call({
 RuanganSearchModel search,@JsonKey(name: 'total_units') int totalUnits, List<RuanganModel> data, RuanganFilterConfigModel filters
});


$RuanganSearchModelCopyWith<$Res> get search;$RuanganFilterConfigModelCopyWith<$Res> get filters;

}
/// @nodoc
class _$RuanganResponseModelCopyWithImpl<$Res>
    implements $RuanganResponseModelCopyWith<$Res> {
  _$RuanganResponseModelCopyWithImpl(this._self, this._then);

  final RuanganResponseModel _self;
  final $Res Function(RuanganResponseModel) _then;

/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? totalUnits = null,Object? data = null,Object? filters = null,}) {
  return _then(RuanganResponseModel(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as RuanganSearchModel,totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<RuanganModel>,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as RuanganFilterConfigModel,
  ));
}
/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganSearchModelCopyWith<$Res> get search {
  
  return $RuanganSearchModelCopyWith<$Res>(_self.search, (value) {
    return _then(_self.copyWith(search: value));
  });
}/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganFilterConfigModelCopyWith<$Res> get filters {
  
  return $RuanganFilterConfigModelCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuanganResponseModel].
extension RuanganResponseModelPatterns on RuanganResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RuanganSearchModel search, @JsonKey(name: 'total_units')  int totalUnits,  List<RuanganModel> data,  RuanganFilterConfigModel filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganResponseModel() when $default != null:
return $default(_that.search,_that.totalUnits,_that.data,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RuanganSearchModel search, @JsonKey(name: 'total_units')  int totalUnits,  List<RuanganModel> data,  RuanganFilterConfigModel filters)  $default,) {final _that = this;
switch (_that) {
case _RuanganResponseModel():
return $default(_that.search,_that.totalUnits,_that.data,_that.filters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RuanganSearchModel search, @JsonKey(name: 'total_units')  int totalUnits,  List<RuanganModel> data,  RuanganFilterConfigModel filters)?  $default,) {final _that = this;
switch (_that) {
case _RuanganResponseModel() when $default != null:
return $default(_that.search,_that.totalUnits,_that.data,_that.filters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganResponseModel implements RuanganResponseModel {
  const _RuanganResponseModel({required this.search, @JsonKey(name: 'total_units') this.totalUnits = 0,  List<RuanganModel> data = const [], required this.filters}): _data = data;
  factory _RuanganResponseModel.fromJson(Map<String, dynamic> json) => _$RuanganResponseModelFromJson(json);

@override final  RuanganSearchModel search;
@override@JsonKey(name: 'total_units') final  int totalUnits;
 final  List<RuanganModel> _data;
@override@JsonKey() List<RuanganModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  RuanganFilterConfigModel filters;

/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganResponseModelCopyWith<_RuanganResponseModel> get copyWith => __$RuanganResponseModelCopyWithImpl<_RuanganResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganResponseModel&&(identical(other.search, search) || other.search == search)&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.filters, filters) || other.filters == filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,search,totalUnits,const DeepCollectionEquality().hash(_data),filters);
}

@override
String toString() {
    return 'RuanganResponseModel(search: $search, totalUnits: $totalUnits, data: $data, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$RuanganResponseModelCopyWith<$Res> implements $RuanganResponseModelCopyWith<$Res> {
  factory _$RuanganResponseModelCopyWith(_RuanganResponseModel value, $Res Function(_RuanganResponseModel) _then) = __$RuanganResponseModelCopyWithImpl;
@override @useResult
$Res call({
 RuanganSearchModel search,@JsonKey(name: 'total_units') int totalUnits, List<RuanganModel> data, RuanganFilterConfigModel filters
});


@override $RuanganSearchModelCopyWith<$Res> get search;@override $RuanganFilterConfigModelCopyWith<$Res> get filters;

}
/// @nodoc
class __$RuanganResponseModelCopyWithImpl<$Res>
    implements _$RuanganResponseModelCopyWith<$Res> {
  __$RuanganResponseModelCopyWithImpl(this._self, this._then);

  final _RuanganResponseModel _self;
  final $Res Function(_RuanganResponseModel) _then;

/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? totalUnits = null,Object? data = null,Object? filters = null,}) {
  return _then(_RuanganResponseModel(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as RuanganSearchModel,totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<RuanganModel>,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as RuanganFilterConfigModel,
  ));
}

/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganSearchModelCopyWith<$Res> get search {
  
  return $RuanganSearchModelCopyWith<$Res>(_self.search, (value) {
    return _then(_self.copyWith(search: value));
  });
}/// Create a copy of RuanganResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganFilterConfigModelCopyWith<$Res> get filters {
  
  return $RuanganFilterConfigModelCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// @nodoc
mixin _$RuanganSearchModel {

 String get placeholder;@JsonKey(name: 'search_fields') List<String> get searchFields;@JsonKey(name: 'match_type') String get matchType;@JsonKey(name: 'case_sensitive') bool get caseSensitive;@JsonKey(name: 'trim_query') bool get trimQuery;
/// Create a copy of RuanganSearchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganSearchModelCopyWith<RuanganSearchModel> get copyWith => _$RuanganSearchModelCopyWithImpl<RuanganSearchModel>(this as RuanganSearchModel, _$identity);

  /// Serializes this RuanganSearchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganSearchModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganSearchModel&&(identical(other.placeholder, _this.placeholder) || other.placeholder == _this.placeholder)&&const DeepCollectionEquality().equals(other.searchFields, _this.searchFields)&&(identical(other.matchType, _this.matchType) || other.matchType == _this.matchType)&&(identical(other.caseSensitive, _this.caseSensitive) || other.caseSensitive == _this.caseSensitive)&&(identical(other.trimQuery, _this.trimQuery) || other.trimQuery == _this.trimQuery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganSearchModel;
  return Object.hash(runtimeType,_this.placeholder,const DeepCollectionEquality().hash(_this.searchFields),_this.matchType,_this.caseSensitive,_this.trimQuery);
}

@override
String toString() {
  final _this = this as RuanganSearchModel;
  return 'RuanganSearchModel(placeholder: ${_this.placeholder}, searchFields: ${_this.searchFields}, matchType: ${_this.matchType}, caseSensitive: ${_this.caseSensitive}, trimQuery: ${_this.trimQuery})';
}


}

/// @nodoc
abstract mixin class $RuanganSearchModelCopyWith<$Res>  {
  factory $RuanganSearchModelCopyWith(RuanganSearchModel value, $Res Function(RuanganSearchModel) _then) = _$RuanganSearchModelCopyWithImpl;
@useResult
$Res call({
 String placeholder,@JsonKey(name: 'search_fields') List<String> searchFields,@JsonKey(name: 'match_type') String matchType,@JsonKey(name: 'case_sensitive') bool caseSensitive,@JsonKey(name: 'trim_query') bool trimQuery
});




}
/// @nodoc
class _$RuanganSearchModelCopyWithImpl<$Res>
    implements $RuanganSearchModelCopyWith<$Res> {
  _$RuanganSearchModelCopyWithImpl(this._self, this._then);

  final RuanganSearchModel _self;
  final $Res Function(RuanganSearchModel) _then;

/// Create a copy of RuanganSearchModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? placeholder = null,Object? searchFields = null,Object? matchType = null,Object? caseSensitive = null,Object? trimQuery = null,}) {
  return _then(RuanganSearchModel(
placeholder: null == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String,searchFields: null == searchFields ? _self.searchFields : searchFields // ignore: cast_nullable_to_non_nullable
as List<String>,matchType: null == matchType ? _self.matchType : matchType // ignore: cast_nullable_to_non_nullable
as String,caseSensitive: null == caseSensitive ? _self.caseSensitive : caseSensitive // ignore: cast_nullable_to_non_nullable
as bool,trimQuery: null == trimQuery ? _self.trimQuery : trimQuery // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganSearchModel].
extension RuanganSearchModelPatterns on RuanganSearchModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganSearchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganSearchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganSearchModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganSearchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganSearchModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganSearchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String placeholder, @JsonKey(name: 'search_fields')  List<String> searchFields, @JsonKey(name: 'match_type')  String matchType, @JsonKey(name: 'case_sensitive')  bool caseSensitive, @JsonKey(name: 'trim_query')  bool trimQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganSearchModel() when $default != null:
return $default(_that.placeholder,_that.searchFields,_that.matchType,_that.caseSensitive,_that.trimQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String placeholder, @JsonKey(name: 'search_fields')  List<String> searchFields, @JsonKey(name: 'match_type')  String matchType, @JsonKey(name: 'case_sensitive')  bool caseSensitive, @JsonKey(name: 'trim_query')  bool trimQuery)  $default,) {final _that = this;
switch (_that) {
case _RuanganSearchModel():
return $default(_that.placeholder,_that.searchFields,_that.matchType,_that.caseSensitive,_that.trimQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String placeholder, @JsonKey(name: 'search_fields')  List<String> searchFields, @JsonKey(name: 'match_type')  String matchType, @JsonKey(name: 'case_sensitive')  bool caseSensitive, @JsonKey(name: 'trim_query')  bool trimQuery)?  $default,) {final _that = this;
switch (_that) {
case _RuanganSearchModel() when $default != null:
return $default(_that.placeholder,_that.searchFields,_that.matchType,_that.caseSensitive,_that.trimQuery);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganSearchModel implements RuanganSearchModel {
  const _RuanganSearchModel({required this.placeholder, @JsonKey(name: 'search_fields') required  List<String> searchFields, @JsonKey(name: 'match_type') required this.matchType, @JsonKey(name: 'case_sensitive') required this.caseSensitive, @JsonKey(name: 'trim_query') required this.trimQuery}): _searchFields = searchFields;
  factory _RuanganSearchModel.fromJson(Map<String, dynamic> json) => _$RuanganSearchModelFromJson(json);

@override final  String placeholder;
 final  List<String> _searchFields;
@override@JsonKey(name: 'search_fields') List<String> get searchFields {
  if (_searchFields is EqualUnmodifiableListView) return _searchFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchFields);
}

@override@JsonKey(name: 'match_type') final  String matchType;
@override@JsonKey(name: 'case_sensitive') final  bool caseSensitive;
@override@JsonKey(name: 'trim_query') final  bool trimQuery;

/// Create a copy of RuanganSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganSearchModelCopyWith<_RuanganSearchModel> get copyWith => __$RuanganSearchModelCopyWithImpl<_RuanganSearchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganSearchModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganSearchModel&&(identical(other.placeholder, placeholder) || other.placeholder == placeholder)&&const DeepCollectionEquality().equals(other.searchFields, _searchFields)&&(identical(other.matchType, matchType) || other.matchType == matchType)&&(identical(other.caseSensitive, caseSensitive) || other.caseSensitive == caseSensitive)&&(identical(other.trimQuery, trimQuery) || other.trimQuery == trimQuery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,placeholder,const DeepCollectionEquality().hash(_searchFields),matchType,caseSensitive,trimQuery);
}

@override
String toString() {
    return 'RuanganSearchModel(placeholder: $placeholder, searchFields: $searchFields, matchType: $matchType, caseSensitive: $caseSensitive, trimQuery: $trimQuery)';
}


}

/// @nodoc
abstract mixin class _$RuanganSearchModelCopyWith<$Res> implements $RuanganSearchModelCopyWith<$Res> {
  factory _$RuanganSearchModelCopyWith(_RuanganSearchModel value, $Res Function(_RuanganSearchModel) _then) = __$RuanganSearchModelCopyWithImpl;
@override @useResult
$Res call({
 String placeholder,@JsonKey(name: 'search_fields') List<String> searchFields,@JsonKey(name: 'match_type') String matchType,@JsonKey(name: 'case_sensitive') bool caseSensitive,@JsonKey(name: 'trim_query') bool trimQuery
});




}
/// @nodoc
class __$RuanganSearchModelCopyWithImpl<$Res>
    implements _$RuanganSearchModelCopyWith<$Res> {
  __$RuanganSearchModelCopyWithImpl(this._self, this._then);

  final _RuanganSearchModel _self;
  final $Res Function(_RuanganSearchModel) _then;

/// Create a copy of RuanganSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? placeholder = null,Object? searchFields = null,Object? matchType = null,Object? caseSensitive = null,Object? trimQuery = null,}) {
  return _then(_RuanganSearchModel(
placeholder: null == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String,searchFields: null == searchFields ? _self._searchFields : searchFields // ignore: cast_nullable_to_non_nullable
as List<String>,matchType: null == matchType ? _self.matchType : matchType // ignore: cast_nullable_to_non_nullable
as String,caseSensitive: null == caseSensitive ? _self.caseSensitive : caseSensitive // ignore: cast_nullable_to_non_nullable
as bool,trimQuery: null == trimQuery ? _self.trimQuery : trimQuery // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuanganModel {

@JsonKey(name: 'room_name') String get roomName; String get description;@JsonKey(name: 'person_in_charge') String get personInCharge; String get status; int get available; int get total;
/// Create a copy of RuanganModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganModelCopyWith<RuanganModel> get copyWith => _$RuanganModelCopyWithImpl<RuanganModel>(this as RuanganModel, _$identity);

  /// Serializes this RuanganModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganModel&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.personInCharge, _this.personInCharge) || other.personInCharge == _this.personInCharge)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganModel;
  return Object.hash(runtimeType,_this.roomName,_this.description,_this.personInCharge,_this.status,_this.available,_this.total);
}

@override
String toString() {
  final _this = this as RuanganModel;
  return 'RuanganModel(roomName: ${_this.roomName}, description: ${_this.description}, personInCharge: ${_this.personInCharge}, status: ${_this.status}, available: ${_this.available}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $RuanganModelCopyWith<$Res>  {
  factory $RuanganModelCopyWith(RuanganModel value, $Res Function(RuanganModel) _then) = _$RuanganModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'room_name') String roomName, String description,@JsonKey(name: 'person_in_charge') String personInCharge, String status, int available, int total
});




}
/// @nodoc
class _$RuanganModelCopyWithImpl<$Res>
    implements $RuanganModelCopyWith<$Res> {
  _$RuanganModelCopyWithImpl(this._self, this._then);

  final RuanganModel _self;
  final $Res Function(RuanganModel) _then;

/// Create a copy of RuanganModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roomName = null,Object? description = null,Object? personInCharge = null,Object? status = null,Object? available = null,Object? total = null,}) {
  return _then(RuanganModel(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,personInCharge: null == personInCharge ? _self.personInCharge : personInCharge // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganModel].
extension RuanganModelPatterns on RuanganModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'room_name')  String roomName,  String description, @JsonKey(name: 'person_in_charge')  String personInCharge,  String status,  int available,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganModel() when $default != null:
return $default(_that.roomName,_that.description,_that.personInCharge,_that.status,_that.available,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'room_name')  String roomName,  String description, @JsonKey(name: 'person_in_charge')  String personInCharge,  String status,  int available,  int total)  $default,) {final _that = this;
switch (_that) {
case _RuanganModel():
return $default(_that.roomName,_that.description,_that.personInCharge,_that.status,_that.available,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'room_name')  String roomName,  String description, @JsonKey(name: 'person_in_charge')  String personInCharge,  String status,  int available,  int total)?  $default,) {final _that = this;
switch (_that) {
case _RuanganModel() when $default != null:
return $default(_that.roomName,_that.description,_that.personInCharge,_that.status,_that.available,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganModel extends RuanganModel {
  const _RuanganModel({@JsonKey(name: 'room_name') required this.roomName, required this.description, @JsonKey(name: 'person_in_charge') required this.personInCharge, required this.status, required this.available, required this.total}): super._();
  factory _RuanganModel.fromJson(Map<String, dynamic> json) => _$RuanganModelFromJson(json);

@override@JsonKey(name: 'room_name') final  String roomName;
@override final  String description;
@override@JsonKey(name: 'person_in_charge') final  String personInCharge;
@override final  String status;
@override final  int available;
@override final  int total;

/// Create a copy of RuanganModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganModelCopyWith<_RuanganModel> get copyWith => __$RuanganModelCopyWithImpl<_RuanganModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganModel&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.description, description) || other.description == description)&&(identical(other.personInCharge, personInCharge) || other.personInCharge == personInCharge)&&(identical(other.status, status) || other.status == status)&&(identical(other.available, available) || other.available == available)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roomName,description,personInCharge,status,available,total);
}

@override
String toString() {
    return 'RuanganModel(roomName: $roomName, description: $description, personInCharge: $personInCharge, status: $status, available: $available, total: $total)';
}


}

/// @nodoc
abstract mixin class _$RuanganModelCopyWith<$Res> implements $RuanganModelCopyWith<$Res> {
  factory _$RuanganModelCopyWith(_RuanganModel value, $Res Function(_RuanganModel) _then) = __$RuanganModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'room_name') String roomName, String description,@JsonKey(name: 'person_in_charge') String personInCharge, String status, int available, int total
});




}
/// @nodoc
class __$RuanganModelCopyWithImpl<$Res>
    implements _$RuanganModelCopyWith<$Res> {
  __$RuanganModelCopyWithImpl(this._self, this._then);

  final _RuanganModel _self;
  final $Res Function(_RuanganModel) _then;

/// Create a copy of RuanganModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roomName = null,Object? description = null,Object? personInCharge = null,Object? status = null,Object? available = null,Object? total = null,}) {
  return _then(_RuanganModel(
roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,personInCharge: null == personInCharge ? _self.personInCharge : personInCharge // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RuanganFilterConfigModel {

 RuanganAvailabilityFilterModel get availability; RuanganConditionFilterModel get condition; RuanganSortFilterModel get sort;
/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganFilterConfigModelCopyWith<RuanganFilterConfigModel> get copyWith => _$RuanganFilterConfigModelCopyWithImpl<RuanganFilterConfigModel>(this as RuanganFilterConfigModel, _$identity);

  /// Serializes this RuanganFilterConfigModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganFilterConfigModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganFilterConfigModel&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganFilterConfigModel;
  return Object.hash(runtimeType,_this.availability,_this.condition,_this.sort);
}

@override
String toString() {
  final _this = this as RuanganFilterConfigModel;
  return 'RuanganFilterConfigModel(availability: ${_this.availability}, condition: ${_this.condition}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $RuanganFilterConfigModelCopyWith<$Res>  {
  factory $RuanganFilterConfigModelCopyWith(RuanganFilterConfigModel value, $Res Function(RuanganFilterConfigModel) _then) = _$RuanganFilterConfigModelCopyWithImpl;
@useResult
$Res call({
 RuanganAvailabilityFilterModel availability, RuanganConditionFilterModel condition, RuanganSortFilterModel sort
});


$RuanganAvailabilityFilterModelCopyWith<$Res> get availability;$RuanganConditionFilterModelCopyWith<$Res> get condition;$RuanganSortFilterModelCopyWith<$Res> get sort;

}
/// @nodoc
class _$RuanganFilterConfigModelCopyWithImpl<$Res>
    implements $RuanganFilterConfigModelCopyWith<$Res> {
  _$RuanganFilterConfigModelCopyWithImpl(this._self, this._then);

  final RuanganFilterConfigModel _self;
  final $Res Function(RuanganFilterConfigModel) _then;

/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availability = null,Object? condition = null,Object? sort = null,}) {
  return _then(RuanganFilterConfigModel(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as RuanganAvailabilityFilterModel,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as RuanganConditionFilterModel,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as RuanganSortFilterModel,
  ));
}
/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganAvailabilityFilterModelCopyWith<$Res> get availability {
  
  return $RuanganAvailabilityFilterModelCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganConditionFilterModelCopyWith<$Res> get condition {
  
  return $RuanganConditionFilterModelCopyWith<$Res>(_self.condition, (value) {
    return _then(_self.copyWith(condition: value));
  });
}/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganSortFilterModelCopyWith<$Res> get sort {
  
  return $RuanganSortFilterModelCopyWith<$Res>(_self.sort, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuanganFilterConfigModel].
extension RuanganFilterConfigModelPatterns on RuanganFilterConfigModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganFilterConfigModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganFilterConfigModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganFilterConfigModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganFilterConfigModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganFilterConfigModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganFilterConfigModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RuanganAvailabilityFilterModel availability,  RuanganConditionFilterModel condition,  RuanganSortFilterModel sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganFilterConfigModel() when $default != null:
return $default(_that.availability,_that.condition,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RuanganAvailabilityFilterModel availability,  RuanganConditionFilterModel condition,  RuanganSortFilterModel sort)  $default,) {final _that = this;
switch (_that) {
case _RuanganFilterConfigModel():
return $default(_that.availability,_that.condition,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RuanganAvailabilityFilterModel availability,  RuanganConditionFilterModel condition,  RuanganSortFilterModel sort)?  $default,) {final _that = this;
switch (_that) {
case _RuanganFilterConfigModel() when $default != null:
return $default(_that.availability,_that.condition,_that.sort);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganFilterConfigModel implements RuanganFilterConfigModel {
  const _RuanganFilterConfigModel({required this.availability, required this.condition, required this.sort});
  factory _RuanganFilterConfigModel.fromJson(Map<String, dynamic> json) => _$RuanganFilterConfigModelFromJson(json);

@override final  RuanganAvailabilityFilterModel availability;
@override final  RuanganConditionFilterModel condition;
@override final  RuanganSortFilterModel sort;

/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganFilterConfigModelCopyWith<_RuanganFilterConfigModel> get copyWith => __$RuanganFilterConfigModelCopyWithImpl<_RuanganFilterConfigModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganFilterConfigModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganFilterConfigModel&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.sort, sort) || other.sort == sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,availability,condition,sort);
}

@override
String toString() {
    return 'RuanganFilterConfigModel(availability: $availability, condition: $condition, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$RuanganFilterConfigModelCopyWith<$Res> implements $RuanganFilterConfigModelCopyWith<$Res> {
  factory _$RuanganFilterConfigModelCopyWith(_RuanganFilterConfigModel value, $Res Function(_RuanganFilterConfigModel) _then) = __$RuanganFilterConfigModelCopyWithImpl;
@override @useResult
$Res call({
 RuanganAvailabilityFilterModel availability, RuanganConditionFilterModel condition, RuanganSortFilterModel sort
});


@override $RuanganAvailabilityFilterModelCopyWith<$Res> get availability;@override $RuanganConditionFilterModelCopyWith<$Res> get condition;@override $RuanganSortFilterModelCopyWith<$Res> get sort;

}
/// @nodoc
class __$RuanganFilterConfigModelCopyWithImpl<$Res>
    implements _$RuanganFilterConfigModelCopyWith<$Res> {
  __$RuanganFilterConfigModelCopyWithImpl(this._self, this._then);

  final _RuanganFilterConfigModel _self;
  final $Res Function(_RuanganFilterConfigModel) _then;

/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? condition = null,Object? sort = null,}) {
  return _then(_RuanganFilterConfigModel(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as RuanganAvailabilityFilterModel,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as RuanganConditionFilterModel,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as RuanganSortFilterModel,
  ));
}

/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganAvailabilityFilterModelCopyWith<$Res> get availability {
  
  return $RuanganAvailabilityFilterModelCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganConditionFilterModelCopyWith<$Res> get condition {
  
  return $RuanganConditionFilterModelCopyWith<$Res>(_self.condition, (value) {
    return _then(_self.copyWith(condition: value));
  });
}/// Create a copy of RuanganFilterConfigModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuanganSortFilterModelCopyWith<$Res> get sort {
  
  return $RuanganSortFilterModelCopyWith<$Res>(_self.sort, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// @nodoc
mixin _$RuanganAvailabilityFilterModel {

 String get label; String get description; String get field; List<RuanganFilterOptionModel> get options;
/// Create a copy of RuanganAvailabilityFilterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganAvailabilityFilterModelCopyWith<RuanganAvailabilityFilterModel> get copyWith => _$RuanganAvailabilityFilterModelCopyWithImpl<RuanganAvailabilityFilterModel>(this as RuanganAvailabilityFilterModel, _$identity);

  /// Serializes this RuanganAvailabilityFilterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganAvailabilityFilterModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganAvailabilityFilterModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.field, _this.field) || other.field == _this.field)&&const DeepCollectionEquality().equals(other.options, _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganAvailabilityFilterModel;
  return Object.hash(runtimeType,_this.label,_this.description,_this.field,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as RuanganAvailabilityFilterModel;
  return 'RuanganAvailabilityFilterModel(label: ${_this.label}, description: ${_this.description}, field: ${_this.field}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuanganAvailabilityFilterModelCopyWith<$Res>  {
  factory $RuanganAvailabilityFilterModelCopyWith(RuanganAvailabilityFilterModel value, $Res Function(RuanganAvailabilityFilterModel) _then) = _$RuanganAvailabilityFilterModelCopyWithImpl;
@useResult
$Res call({
 String label, String description, String field, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class _$RuanganAvailabilityFilterModelCopyWithImpl<$Res>
    implements $RuanganAvailabilityFilterModelCopyWith<$Res> {
  _$RuanganAvailabilityFilterModelCopyWithImpl(this._self, this._then);

  final RuanganAvailabilityFilterModel _self;
  final $Res Function(RuanganAvailabilityFilterModel) _then;

/// Create a copy of RuanganAvailabilityFilterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? description = null,Object? field = null,Object? options = null,}) {
  return _then(RuanganAvailabilityFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganAvailabilityFilterModel].
extension RuanganAvailabilityFilterModelPatterns on RuanganAvailabilityFilterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganAvailabilityFilterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganAvailabilityFilterModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganAvailabilityFilterModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.field,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)  $default,) {final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel():
return $default(_that.label,_that.description,_that.field,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)?  $default,) {final _that = this;
switch (_that) {
case _RuanganAvailabilityFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.field,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganAvailabilityFilterModel implements RuanganAvailabilityFilterModel {
  const _RuanganAvailabilityFilterModel({required this.label, required this.description, required this.field, required  List<RuanganFilterOptionModel> options}): _options = options;
  factory _RuanganAvailabilityFilterModel.fromJson(Map<String, dynamic> json) => _$RuanganAvailabilityFilterModelFromJson(json);

@override final  String label;
@override final  String description;
@override final  String field;
 final  List<RuanganFilterOptionModel> _options;
@override List<RuanganFilterOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of RuanganAvailabilityFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganAvailabilityFilterModelCopyWith<_RuanganAvailabilityFilterModel> get copyWith => __$RuanganAvailabilityFilterModelCopyWithImpl<_RuanganAvailabilityFilterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganAvailabilityFilterModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganAvailabilityFilterModel&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.field, field) || other.field == field)&&const DeepCollectionEquality().equals(other.options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,description,field,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'RuanganAvailabilityFilterModel(label: $label, description: $description, field: $field, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuanganAvailabilityFilterModelCopyWith<$Res> implements $RuanganAvailabilityFilterModelCopyWith<$Res> {
  factory _$RuanganAvailabilityFilterModelCopyWith(_RuanganAvailabilityFilterModel value, $Res Function(_RuanganAvailabilityFilterModel) _then) = __$RuanganAvailabilityFilterModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, String field, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class __$RuanganAvailabilityFilterModelCopyWithImpl<$Res>
    implements _$RuanganAvailabilityFilterModelCopyWith<$Res> {
  __$RuanganAvailabilityFilterModelCopyWithImpl(this._self, this._then);

  final _RuanganAvailabilityFilterModel _self;
  final $Res Function(_RuanganAvailabilityFilterModel) _then;

/// Create a copy of RuanganAvailabilityFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? field = null,Object? options = null,}) {
  return _then(_RuanganAvailabilityFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}


}


/// @nodoc
mixin _$RuanganConditionFilterModel {

 String get label; String get description; String get field; List<RuanganFilterOptionModel> get options;
/// Create a copy of RuanganConditionFilterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganConditionFilterModelCopyWith<RuanganConditionFilterModel> get copyWith => _$RuanganConditionFilterModelCopyWithImpl<RuanganConditionFilterModel>(this as RuanganConditionFilterModel, _$identity);

  /// Serializes this RuanganConditionFilterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganConditionFilterModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganConditionFilterModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.field, _this.field) || other.field == _this.field)&&const DeepCollectionEquality().equals(other.options, _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganConditionFilterModel;
  return Object.hash(runtimeType,_this.label,_this.description,_this.field,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as RuanganConditionFilterModel;
  return 'RuanganConditionFilterModel(label: ${_this.label}, description: ${_this.description}, field: ${_this.field}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuanganConditionFilterModelCopyWith<$Res>  {
  factory $RuanganConditionFilterModelCopyWith(RuanganConditionFilterModel value, $Res Function(RuanganConditionFilterModel) _then) = _$RuanganConditionFilterModelCopyWithImpl;
@useResult
$Res call({
 String label, String description, String field, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class _$RuanganConditionFilterModelCopyWithImpl<$Res>
    implements $RuanganConditionFilterModelCopyWith<$Res> {
  _$RuanganConditionFilterModelCopyWithImpl(this._self, this._then);

  final RuanganConditionFilterModel _self;
  final $Res Function(RuanganConditionFilterModel) _then;

/// Create a copy of RuanganConditionFilterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? description = null,Object? field = null,Object? options = null,}) {
  return _then(RuanganConditionFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganConditionFilterModel].
extension RuanganConditionFilterModelPatterns on RuanganConditionFilterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganConditionFilterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganConditionFilterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganConditionFilterModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganConditionFilterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganConditionFilterModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganConditionFilterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganConditionFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.field,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)  $default,) {final _that = this;
switch (_that) {
case _RuanganConditionFilterModel():
return $default(_that.label,_that.description,_that.field,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String description,  String field,  List<RuanganFilterOptionModel> options)?  $default,) {final _that = this;
switch (_that) {
case _RuanganConditionFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.field,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganConditionFilterModel implements RuanganConditionFilterModel {
  const _RuanganConditionFilterModel({required this.label, required this.description, required this.field, required  List<RuanganFilterOptionModel> options}): _options = options;
  factory _RuanganConditionFilterModel.fromJson(Map<String, dynamic> json) => _$RuanganConditionFilterModelFromJson(json);

@override final  String label;
@override final  String description;
@override final  String field;
 final  List<RuanganFilterOptionModel> _options;
@override List<RuanganFilterOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of RuanganConditionFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganConditionFilterModelCopyWith<_RuanganConditionFilterModel> get copyWith => __$RuanganConditionFilterModelCopyWithImpl<_RuanganConditionFilterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganConditionFilterModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganConditionFilterModel&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.field, field) || other.field == field)&&const DeepCollectionEquality().equals(other.options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,description,field,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'RuanganConditionFilterModel(label: $label, description: $description, field: $field, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuanganConditionFilterModelCopyWith<$Res> implements $RuanganConditionFilterModelCopyWith<$Res> {
  factory _$RuanganConditionFilterModelCopyWith(_RuanganConditionFilterModel value, $Res Function(_RuanganConditionFilterModel) _then) = __$RuanganConditionFilterModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, String field, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class __$RuanganConditionFilterModelCopyWithImpl<$Res>
    implements _$RuanganConditionFilterModelCopyWith<$Res> {
  __$RuanganConditionFilterModelCopyWithImpl(this._self, this._then);

  final _RuanganConditionFilterModel _self;
  final $Res Function(_RuanganConditionFilterModel) _then;

/// Create a copy of RuanganConditionFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? field = null,Object? options = null,}) {
  return _then(_RuanganConditionFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}


}


/// @nodoc
mixin _$RuanganSortFilterModel {

 String get label; String get description; List<RuanganFilterOptionModel> get options;
/// Create a copy of RuanganSortFilterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganSortFilterModelCopyWith<RuanganSortFilterModel> get copyWith => _$RuanganSortFilterModelCopyWithImpl<RuanganSortFilterModel>(this as RuanganSortFilterModel, _$identity);

  /// Serializes this RuanganSortFilterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganSortFilterModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganSortFilterModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.options, _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganSortFilterModel;
  return Object.hash(runtimeType,_this.label,_this.description,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as RuanganSortFilterModel;
  return 'RuanganSortFilterModel(label: ${_this.label}, description: ${_this.description}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuanganSortFilterModelCopyWith<$Res>  {
  factory $RuanganSortFilterModelCopyWith(RuanganSortFilterModel value, $Res Function(RuanganSortFilterModel) _then) = _$RuanganSortFilterModelCopyWithImpl;
@useResult
$Res call({
 String label, String description, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class _$RuanganSortFilterModelCopyWithImpl<$Res>
    implements $RuanganSortFilterModelCopyWith<$Res> {
  _$RuanganSortFilterModelCopyWithImpl(this._self, this._then);

  final RuanganSortFilterModel _self;
  final $Res Function(RuanganSortFilterModel) _then;

/// Create a copy of RuanganSortFilterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? description = null,Object? options = null,}) {
  return _then(RuanganSortFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganSortFilterModel].
extension RuanganSortFilterModelPatterns on RuanganSortFilterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganSortFilterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganSortFilterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganSortFilterModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganSortFilterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganSortFilterModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganSortFilterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String description,  List<RuanganFilterOptionModel> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganSortFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String description,  List<RuanganFilterOptionModel> options)  $default,) {final _that = this;
switch (_that) {
case _RuanganSortFilterModel():
return $default(_that.label,_that.description,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String description,  List<RuanganFilterOptionModel> options)?  $default,) {final _that = this;
switch (_that) {
case _RuanganSortFilterModel() when $default != null:
return $default(_that.label,_that.description,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganSortFilterModel implements RuanganSortFilterModel {
  const _RuanganSortFilterModel({required this.label, required this.description, required  List<RuanganFilterOptionModel> options}): _options = options;
  factory _RuanganSortFilterModel.fromJson(Map<String, dynamic> json) => _$RuanganSortFilterModelFromJson(json);

@override final  String label;
@override final  String description;
 final  List<RuanganFilterOptionModel> _options;
@override List<RuanganFilterOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of RuanganSortFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganSortFilterModelCopyWith<_RuanganSortFilterModel> get copyWith => __$RuanganSortFilterModelCopyWithImpl<_RuanganSortFilterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganSortFilterModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganSortFilterModel&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,description,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'RuanganSortFilterModel(label: $label, description: $description, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuanganSortFilterModelCopyWith<$Res> implements $RuanganSortFilterModelCopyWith<$Res> {
  factory _$RuanganSortFilterModelCopyWith(_RuanganSortFilterModel value, $Res Function(_RuanganSortFilterModel) _then) = __$RuanganSortFilterModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, List<RuanganFilterOptionModel> options
});




}
/// @nodoc
class __$RuanganSortFilterModelCopyWithImpl<$Res>
    implements _$RuanganSortFilterModelCopyWith<$Res> {
  __$RuanganSortFilterModelCopyWithImpl(this._self, this._then);

  final _RuanganSortFilterModel _self;
  final $Res Function(_RuanganSortFilterModel) _then;

/// Create a copy of RuanganSortFilterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? options = null,}) {
  return _then(_RuanganSortFilterModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<RuanganFilterOptionModel>,
  ));
}


}


/// @nodoc
mixin _$RuanganFilterOptionModel {

 String get label; String get value; double? get min; double? get max;
/// Create a copy of RuanganFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuanganFilterOptionModelCopyWith<RuanganFilterOptionModel> get copyWith => _$RuanganFilterOptionModelCopyWithImpl<RuanganFilterOptionModel>(this as RuanganFilterOptionModel, _$identity);

  /// Serializes this RuanganFilterOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuanganFilterOptionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuanganFilterOptionModel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.min, _this.min) || other.min == _this.min)&&(identical(other.max, _this.max) || other.max == _this.max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuanganFilterOptionModel;
  return Object.hash(runtimeType,_this.label,_this.value,_this.min,_this.max);
}

@override
String toString() {
  final _this = this as RuanganFilterOptionModel;
  return 'RuanganFilterOptionModel(label: ${_this.label}, value: ${_this.value}, min: ${_this.min}, max: ${_this.max})';
}


}

/// @nodoc
abstract mixin class $RuanganFilterOptionModelCopyWith<$Res>  {
  factory $RuanganFilterOptionModelCopyWith(RuanganFilterOptionModel value, $Res Function(RuanganFilterOptionModel) _then) = _$RuanganFilterOptionModelCopyWithImpl;
@useResult
$Res call({
 String label, String value, double? min, double? max
});




}
/// @nodoc
class _$RuanganFilterOptionModelCopyWithImpl<$Res>
    implements $RuanganFilterOptionModelCopyWith<$Res> {
  _$RuanganFilterOptionModelCopyWithImpl(this._self, this._then);

  final RuanganFilterOptionModel _self;
  final $Res Function(RuanganFilterOptionModel) _then;

/// Create a copy of RuanganFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? min = freezed,Object? max = freezed,}) {
  return _then(RuanganFilterOptionModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [RuanganFilterOptionModel].
extension RuanganFilterOptionModelPatterns on RuanganFilterOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuanganFilterOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuanganFilterOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuanganFilterOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _RuanganFilterOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuanganFilterOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _RuanganFilterOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value,  double? min,  double? max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuanganFilterOptionModel() when $default != null:
return $default(_that.label,_that.value,_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value,  double? min,  double? max)  $default,) {final _that = this;
switch (_that) {
case _RuanganFilterOptionModel():
return $default(_that.label,_that.value,_that.min,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value,  double? min,  double? max)?  $default,) {final _that = this;
switch (_that) {
case _RuanganFilterOptionModel() when $default != null:
return $default(_that.label,_that.value,_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuanganFilterOptionModel implements RuanganFilterOptionModel {
  const _RuanganFilterOptionModel({required this.label, required this.value, this.min, this.max});
  factory _RuanganFilterOptionModel.fromJson(Map<String, dynamic> json) => _$RuanganFilterOptionModelFromJson(json);

@override final  String label;
@override final  String value;
@override final  double? min;
@override final  double? max;

/// Create a copy of RuanganFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuanganFilterOptionModelCopyWith<_RuanganFilterOptionModel> get copyWith => __$RuanganFilterOptionModelCopyWithImpl<_RuanganFilterOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuanganFilterOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuanganFilterOptionModel&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value,min,max);
}

@override
String toString() {
    return 'RuanganFilterOptionModel(label: $label, value: $value, min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class _$RuanganFilterOptionModelCopyWith<$Res> implements $RuanganFilterOptionModelCopyWith<$Res> {
  factory _$RuanganFilterOptionModelCopyWith(_RuanganFilterOptionModel value, $Res Function(_RuanganFilterOptionModel) _then) = __$RuanganFilterOptionModelCopyWithImpl;
@override @useResult
$Res call({
 String label, String value, double? min, double? max
});




}
/// @nodoc
class __$RuanganFilterOptionModelCopyWithImpl<$Res>
    implements _$RuanganFilterOptionModelCopyWith<$Res> {
  __$RuanganFilterOptionModelCopyWithImpl(this._self, this._then);

  final _RuanganFilterOptionModel _self;
  final $Res Function(_RuanganFilterOptionModel) _then;

/// Create a copy of RuanganFilterOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? min = freezed,Object? max = freezed,}) {
  return _then(_RuanganFilterOptionModel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
