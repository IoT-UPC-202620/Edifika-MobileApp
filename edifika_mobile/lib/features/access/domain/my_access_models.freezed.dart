// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_access_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DoorReservationSummary {

 int get id; String get startsAt; String get endsAt; bool get mine;
/// Create a copy of DoorReservationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoorReservationSummaryCopyWith<DoorReservationSummary> get copyWith => _$DoorReservationSummaryCopyWithImpl<DoorReservationSummary>(this as DoorReservationSummary, _$identity);

  /// Serializes this DoorReservationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoorReservationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.mine, mine) || other.mine == mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,startsAt,endsAt,mine);

@override
String toString() {
  return 'DoorReservationSummary(id: $id, startsAt: $startsAt, endsAt: $endsAt, mine: $mine)';
}


}

/// @nodoc
abstract mixin class $DoorReservationSummaryCopyWith<$Res>  {
  factory $DoorReservationSummaryCopyWith(DoorReservationSummary value, $Res Function(DoorReservationSummary) _then) = _$DoorReservationSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String startsAt, String endsAt, bool mine
});




}
/// @nodoc
class _$DoorReservationSummaryCopyWithImpl<$Res>
    implements $DoorReservationSummaryCopyWith<$Res> {
  _$DoorReservationSummaryCopyWithImpl(this._self, this._then);

  final DoorReservationSummary _self;
  final $Res Function(DoorReservationSummary) _then;

/// Create a copy of DoorReservationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startsAt = null,Object? endsAt = null,Object? mine = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DoorReservationSummary].
extension DoorReservationSummaryPatterns on DoorReservationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoorReservationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoorReservationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoorReservationSummary value)  $default,){
final _that = this;
switch (_that) {
case _DoorReservationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoorReservationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DoorReservationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String startsAt,  String endsAt,  bool mine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoorReservationSummary() when $default != null:
return $default(_that.id,_that.startsAt,_that.endsAt,_that.mine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String startsAt,  String endsAt,  bool mine)  $default,) {final _that = this;
switch (_that) {
case _DoorReservationSummary():
return $default(_that.id,_that.startsAt,_that.endsAt,_that.mine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String startsAt,  String endsAt,  bool mine)?  $default,) {final _that = this;
switch (_that) {
case _DoorReservationSummary() when $default != null:
return $default(_that.id,_that.startsAt,_that.endsAt,_that.mine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoorReservationSummary implements DoorReservationSummary {
  const _DoorReservationSummary({required this.id, required this.startsAt, required this.endsAt, this.mine = false});
  factory _DoorReservationSummary.fromJson(Map<String, dynamic> json) => _$DoorReservationSummaryFromJson(json);

@override final  int id;
@override final  String startsAt;
@override final  String endsAt;
@override@JsonKey() final  bool mine;

/// Create a copy of DoorReservationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoorReservationSummaryCopyWith<_DoorReservationSummary> get copyWith => __$DoorReservationSummaryCopyWithImpl<_DoorReservationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoorReservationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoorReservationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.mine, mine) || other.mine == mine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,startsAt,endsAt,mine);

@override
String toString() {
  return 'DoorReservationSummary(id: $id, startsAt: $startsAt, endsAt: $endsAt, mine: $mine)';
}


}

/// @nodoc
abstract mixin class _$DoorReservationSummaryCopyWith<$Res> implements $DoorReservationSummaryCopyWith<$Res> {
  factory _$DoorReservationSummaryCopyWith(_DoorReservationSummary value, $Res Function(_DoorReservationSummary) _then) = __$DoorReservationSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String startsAt, String endsAt, bool mine
});




}
/// @nodoc
class __$DoorReservationSummaryCopyWithImpl<$Res>
    implements _$DoorReservationSummaryCopyWith<$Res> {
  __$DoorReservationSummaryCopyWithImpl(this._self, this._then);

  final _DoorReservationSummary _self;
  final $Res Function(_DoorReservationSummary) _then;

/// Create a copy of DoorReservationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startsAt = null,Object? endsAt = null,Object? mine = null,}) {
  return _then(_DoorReservationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$DoorSummary {

 int get deviceId; String get deviceCode; String get name; String get location; int? get buildingId; String get status; String get accessMode; DoorReservationSummary? get currentReservation; String? get ledColor; bool get canEnter; bool get canReserve; bool get canChangeLed;
/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoorSummaryCopyWith<DoorSummary> get copyWith => _$DoorSummaryCopyWithImpl<DoorSummary>(this as DoorSummary, _$identity);

  /// Serializes this DoorSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoorSummary&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.buildingId, buildingId) || other.buildingId == buildingId)&&(identical(other.status, status) || other.status == status)&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.currentReservation, currentReservation) || other.currentReservation == currentReservation)&&(identical(other.ledColor, ledColor) || other.ledColor == ledColor)&&(identical(other.canEnter, canEnter) || other.canEnter == canEnter)&&(identical(other.canReserve, canReserve) || other.canReserve == canReserve)&&(identical(other.canChangeLed, canChangeLed) || other.canChangeLed == canChangeLed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deviceId,deviceCode,name,location,buildingId,status,accessMode,currentReservation,ledColor,canEnter,canReserve,canChangeLed);

@override
String toString() {
  return 'DoorSummary(deviceId: $deviceId, deviceCode: $deviceCode, name: $name, location: $location, buildingId: $buildingId, status: $status, accessMode: $accessMode, currentReservation: $currentReservation, ledColor: $ledColor, canEnter: $canEnter, canReserve: $canReserve, canChangeLed: $canChangeLed)';
}


}

/// @nodoc
abstract mixin class $DoorSummaryCopyWith<$Res>  {
  factory $DoorSummaryCopyWith(DoorSummary value, $Res Function(DoorSummary) _then) = _$DoorSummaryCopyWithImpl;
@useResult
$Res call({
 int deviceId, String deviceCode, String name, String location, int? buildingId, String status, String accessMode, DoorReservationSummary? currentReservation, String? ledColor, bool canEnter, bool canReserve, bool canChangeLed
});


$DoorReservationSummaryCopyWith<$Res>? get currentReservation;

}
/// @nodoc
class _$DoorSummaryCopyWithImpl<$Res>
    implements $DoorSummaryCopyWith<$Res> {
  _$DoorSummaryCopyWithImpl(this._self, this._then);

  final DoorSummary _self;
  final $Res Function(DoorSummary) _then;

/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? deviceCode = null,Object? name = null,Object? location = null,Object? buildingId = freezed,Object? status = null,Object? accessMode = null,Object? currentReservation = freezed,Object? ledColor = freezed,Object? canEnter = null,Object? canReserve = null,Object? canChangeLed = null,}) {
  return _then(_self.copyWith(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int,deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,buildingId: freezed == buildingId ? _self.buildingId : buildingId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as String,currentReservation: freezed == currentReservation ? _self.currentReservation : currentReservation // ignore: cast_nullable_to_non_nullable
as DoorReservationSummary?,ledColor: freezed == ledColor ? _self.ledColor : ledColor // ignore: cast_nullable_to_non_nullable
as String?,canEnter: null == canEnter ? _self.canEnter : canEnter // ignore: cast_nullable_to_non_nullable
as bool,canReserve: null == canReserve ? _self.canReserve : canReserve // ignore: cast_nullable_to_non_nullable
as bool,canChangeLed: null == canChangeLed ? _self.canChangeLed : canChangeLed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoorReservationSummaryCopyWith<$Res>? get currentReservation {
    if (_self.currentReservation == null) {
    return null;
  }

  return $DoorReservationSummaryCopyWith<$Res>(_self.currentReservation!, (value) {
    return _then(_self.copyWith(currentReservation: value));
  });
}
}


/// Adds pattern-matching-related methods to [DoorSummary].
extension DoorSummaryPatterns on DoorSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoorSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoorSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoorSummary value)  $default,){
final _that = this;
switch (_that) {
case _DoorSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoorSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DoorSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int deviceId,  String deviceCode,  String name,  String location,  int? buildingId,  String status,  String accessMode,  DoorReservationSummary? currentReservation,  String? ledColor,  bool canEnter,  bool canReserve,  bool canChangeLed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoorSummary() when $default != null:
return $default(_that.deviceId,_that.deviceCode,_that.name,_that.location,_that.buildingId,_that.status,_that.accessMode,_that.currentReservation,_that.ledColor,_that.canEnter,_that.canReserve,_that.canChangeLed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int deviceId,  String deviceCode,  String name,  String location,  int? buildingId,  String status,  String accessMode,  DoorReservationSummary? currentReservation,  String? ledColor,  bool canEnter,  bool canReserve,  bool canChangeLed)  $default,) {final _that = this;
switch (_that) {
case _DoorSummary():
return $default(_that.deviceId,_that.deviceCode,_that.name,_that.location,_that.buildingId,_that.status,_that.accessMode,_that.currentReservation,_that.ledColor,_that.canEnter,_that.canReserve,_that.canChangeLed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int deviceId,  String deviceCode,  String name,  String location,  int? buildingId,  String status,  String accessMode,  DoorReservationSummary? currentReservation,  String? ledColor,  bool canEnter,  bool canReserve,  bool canChangeLed)?  $default,) {final _that = this;
switch (_that) {
case _DoorSummary() when $default != null:
return $default(_that.deviceId,_that.deviceCode,_that.name,_that.location,_that.buildingId,_that.status,_that.accessMode,_that.currentReservation,_that.ledColor,_that.canEnter,_that.canReserve,_that.canChangeLed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DoorSummary implements DoorSummary {
  const _DoorSummary({required this.deviceId, required this.deviceCode, required this.name, this.location = '', this.buildingId, required this.status, this.accessMode = 'FREE_ACCESS', this.currentReservation, this.ledColor, this.canEnter = false, this.canReserve = false, this.canChangeLed = false});
  factory _DoorSummary.fromJson(Map<String, dynamic> json) => _$DoorSummaryFromJson(json);

@override final  int deviceId;
@override final  String deviceCode;
@override final  String name;
@override@JsonKey() final  String location;
@override final  int? buildingId;
@override final  String status;
@override@JsonKey() final  String accessMode;
@override final  DoorReservationSummary? currentReservation;
@override final  String? ledColor;
@override@JsonKey() final  bool canEnter;
@override@JsonKey() final  bool canReserve;
@override@JsonKey() final  bool canChangeLed;

/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoorSummaryCopyWith<_DoorSummary> get copyWith => __$DoorSummaryCopyWithImpl<_DoorSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DoorSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoorSummary&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.buildingId, buildingId) || other.buildingId == buildingId)&&(identical(other.status, status) || other.status == status)&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.currentReservation, currentReservation) || other.currentReservation == currentReservation)&&(identical(other.ledColor, ledColor) || other.ledColor == ledColor)&&(identical(other.canEnter, canEnter) || other.canEnter == canEnter)&&(identical(other.canReserve, canReserve) || other.canReserve == canReserve)&&(identical(other.canChangeLed, canChangeLed) || other.canChangeLed == canChangeLed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deviceId,deviceCode,name,location,buildingId,status,accessMode,currentReservation,ledColor,canEnter,canReserve,canChangeLed);

@override
String toString() {
  return 'DoorSummary(deviceId: $deviceId, deviceCode: $deviceCode, name: $name, location: $location, buildingId: $buildingId, status: $status, accessMode: $accessMode, currentReservation: $currentReservation, ledColor: $ledColor, canEnter: $canEnter, canReserve: $canReserve, canChangeLed: $canChangeLed)';
}


}

/// @nodoc
abstract mixin class _$DoorSummaryCopyWith<$Res> implements $DoorSummaryCopyWith<$Res> {
  factory _$DoorSummaryCopyWith(_DoorSummary value, $Res Function(_DoorSummary) _then) = __$DoorSummaryCopyWithImpl;
@override @useResult
$Res call({
 int deviceId, String deviceCode, String name, String location, int? buildingId, String status, String accessMode, DoorReservationSummary? currentReservation, String? ledColor, bool canEnter, bool canReserve, bool canChangeLed
});


@override $DoorReservationSummaryCopyWith<$Res>? get currentReservation;

}
/// @nodoc
class __$DoorSummaryCopyWithImpl<$Res>
    implements _$DoorSummaryCopyWith<$Res> {
  __$DoorSummaryCopyWithImpl(this._self, this._then);

  final _DoorSummary _self;
  final $Res Function(_DoorSummary) _then;

/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? deviceCode = null,Object? name = null,Object? location = null,Object? buildingId = freezed,Object? status = null,Object? accessMode = null,Object? currentReservation = freezed,Object? ledColor = freezed,Object? canEnter = null,Object? canReserve = null,Object? canChangeLed = null,}) {
  return _then(_DoorSummary(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int,deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,buildingId: freezed == buildingId ? _self.buildingId : buildingId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as String,currentReservation: freezed == currentReservation ? _self.currentReservation : currentReservation // ignore: cast_nullable_to_non_nullable
as DoorReservationSummary?,ledColor: freezed == ledColor ? _self.ledColor : ledColor // ignore: cast_nullable_to_non_nullable
as String?,canEnter: null == canEnter ? _self.canEnter : canEnter // ignore: cast_nullable_to_non_nullable
as bool,canReserve: null == canReserve ? _self.canReserve : canReserve // ignore: cast_nullable_to_non_nullable
as bool,canChangeLed: null == canChangeLed ? _self.canChangeLed : canChangeLed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DoorSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoorReservationSummaryCopyWith<$Res>? get currentReservation {
    if (_self.currentReservation == null) {
    return null;
  }

  return $DoorReservationSummaryCopyWith<$Res>(_self.currentReservation!, (value) {
    return _then(_self.copyWith(currentReservation: value));
  });
}
}


/// @nodoc
mixin _$AccessAttempt {

 int get id; int? get deviceId; String get deviceCode; int? get userId; int? get credentialId; String get rfidUidMasked; String get accessMode; String get result; String get reason; String get occurredAt; String? get receivedAt;
/// Create a copy of AccessAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessAttemptCopyWith<AccessAttempt> get copyWith => _$AccessAttemptCopyWithImpl<AccessAttempt>(this as AccessAttempt, _$identity);

  /// Serializes this AccessAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.credentialId, credentialId) || other.credentialId == credentialId)&&(identical(other.rfidUidMasked, rfidUidMasked) || other.rfidUidMasked == rfidUidMasked)&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.result, result) || other.result == result)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,deviceId,deviceCode,userId,credentialId,rfidUidMasked,accessMode,result,reason,occurredAt,receivedAt);

@override
String toString() {
  return 'AccessAttempt(id: $id, deviceId: $deviceId, deviceCode: $deviceCode, userId: $userId, credentialId: $credentialId, rfidUidMasked: $rfidUidMasked, accessMode: $accessMode, result: $result, reason: $reason, occurredAt: $occurredAt, receivedAt: $receivedAt)';
}


}

/// @nodoc
abstract mixin class $AccessAttemptCopyWith<$Res>  {
  factory $AccessAttemptCopyWith(AccessAttempt value, $Res Function(AccessAttempt) _then) = _$AccessAttemptCopyWithImpl;
@useResult
$Res call({
 int id, int? deviceId, String deviceCode, int? userId, int? credentialId, String rfidUidMasked, String accessMode, String result, String reason, String occurredAt, String? receivedAt
});




}
/// @nodoc
class _$AccessAttemptCopyWithImpl<$Res>
    implements $AccessAttemptCopyWith<$Res> {
  _$AccessAttemptCopyWithImpl(this._self, this._then);

  final AccessAttempt _self;
  final $Res Function(AccessAttempt) _then;

/// Create a copy of AccessAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? deviceId = freezed,Object? deviceCode = null,Object? userId = freezed,Object? credentialId = freezed,Object? rfidUidMasked = null,Object? accessMode = null,Object? result = null,Object? reason = null,Object? occurredAt = null,Object? receivedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int?,deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,credentialId: freezed == credentialId ? _self.credentialId : credentialId // ignore: cast_nullable_to_non_nullable
as int?,rfidUidMasked: null == rfidUidMasked ? _self.rfidUidMasked : rfidUidMasked // ignore: cast_nullable_to_non_nullable
as String,accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as String,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccessAttempt].
extension AccessAttemptPatterns on AccessAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccessAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccessAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccessAttempt value)  $default,){
final _that = this;
switch (_that) {
case _AccessAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccessAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _AccessAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? deviceId,  String deviceCode,  int? userId,  int? credentialId,  String rfidUidMasked,  String accessMode,  String result,  String reason,  String occurredAt,  String? receivedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccessAttempt() when $default != null:
return $default(_that.id,_that.deviceId,_that.deviceCode,_that.userId,_that.credentialId,_that.rfidUidMasked,_that.accessMode,_that.result,_that.reason,_that.occurredAt,_that.receivedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? deviceId,  String deviceCode,  int? userId,  int? credentialId,  String rfidUidMasked,  String accessMode,  String result,  String reason,  String occurredAt,  String? receivedAt)  $default,) {final _that = this;
switch (_that) {
case _AccessAttempt():
return $default(_that.id,_that.deviceId,_that.deviceCode,_that.userId,_that.credentialId,_that.rfidUidMasked,_that.accessMode,_that.result,_that.reason,_that.occurredAt,_that.receivedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? deviceId,  String deviceCode,  int? userId,  int? credentialId,  String rfidUidMasked,  String accessMode,  String result,  String reason,  String occurredAt,  String? receivedAt)?  $default,) {final _that = this;
switch (_that) {
case _AccessAttempt() when $default != null:
return $default(_that.id,_that.deviceId,_that.deviceCode,_that.userId,_that.credentialId,_that.rfidUidMasked,_that.accessMode,_that.result,_that.reason,_that.occurredAt,_that.receivedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccessAttempt extends AccessAttempt {
  const _AccessAttempt({required this.id, this.deviceId, this.deviceCode = '', this.userId, this.credentialId, this.rfidUidMasked = '', this.accessMode = '', required this.result, this.reason = '', required this.occurredAt, this.receivedAt}): super._();
  factory _AccessAttempt.fromJson(Map<String, dynamic> json) => _$AccessAttemptFromJson(json);

@override final  int id;
@override final  int? deviceId;
@override@JsonKey() final  String deviceCode;
@override final  int? userId;
@override final  int? credentialId;
@override@JsonKey() final  String rfidUidMasked;
@override@JsonKey() final  String accessMode;
@override final  String result;
@override@JsonKey() final  String reason;
@override final  String occurredAt;
@override final  String? receivedAt;

/// Create a copy of AccessAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccessAttemptCopyWith<_AccessAttempt> get copyWith => __$AccessAttemptCopyWithImpl<_AccessAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccessAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccessAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.credentialId, credentialId) || other.credentialId == credentialId)&&(identical(other.rfidUidMasked, rfidUidMasked) || other.rfidUidMasked == rfidUidMasked)&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.result, result) || other.result == result)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,deviceId,deviceCode,userId,credentialId,rfidUidMasked,accessMode,result,reason,occurredAt,receivedAt);

@override
String toString() {
  return 'AccessAttempt(id: $id, deviceId: $deviceId, deviceCode: $deviceCode, userId: $userId, credentialId: $credentialId, rfidUidMasked: $rfidUidMasked, accessMode: $accessMode, result: $result, reason: $reason, occurredAt: $occurredAt, receivedAt: $receivedAt)';
}


}

/// @nodoc
abstract mixin class _$AccessAttemptCopyWith<$Res> implements $AccessAttemptCopyWith<$Res> {
  factory _$AccessAttemptCopyWith(_AccessAttempt value, $Res Function(_AccessAttempt) _then) = __$AccessAttemptCopyWithImpl;
@override @useResult
$Res call({
 int id, int? deviceId, String deviceCode, int? userId, int? credentialId, String rfidUidMasked, String accessMode, String result, String reason, String occurredAt, String? receivedAt
});




}
/// @nodoc
class __$AccessAttemptCopyWithImpl<$Res>
    implements _$AccessAttemptCopyWith<$Res> {
  __$AccessAttemptCopyWithImpl(this._self, this._then);

  final _AccessAttempt _self;
  final $Res Function(_AccessAttempt) _then;

/// Create a copy of AccessAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? deviceId = freezed,Object? deviceCode = null,Object? userId = freezed,Object? credentialId = freezed,Object? rfidUidMasked = null,Object? accessMode = null,Object? result = null,Object? reason = null,Object? occurredAt = null,Object? receivedAt = freezed,}) {
  return _then(_AccessAttempt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int?,deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,credentialId: freezed == credentialId ? _self.credentialId : credentialId // ignore: cast_nullable_to_non_nullable
as int?,rfidUidMasked: null == rfidUidMasked ? _self.rfidUidMasked : rfidUidMasked // ignore: cast_nullable_to_non_nullable
as String,accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as String,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
