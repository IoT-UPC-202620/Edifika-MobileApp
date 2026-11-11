// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_access_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyAccessState {

 LoadStatus get status; String? get error; List<DoorSummary> get doors; List<AccessCredential> get credentials; List<AccessAttempt> get attempts;/// La API no expone `/access/me` (fake API).
 bool get unavailable;
/// Create a copy of MyAccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyAccessStateCopyWith<MyAccessState> get copyWith => _$MyAccessStateCopyWithImpl<MyAccessState>(this as MyAccessState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyAccessState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.doors, doors)&&const DeepCollectionEquality().equals(other.credentials, credentials)&&const DeepCollectionEquality().equals(other.attempts, attempts)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,const DeepCollectionEquality().hash(doors),const DeepCollectionEquality().hash(credentials),const DeepCollectionEquality().hash(attempts),unavailable);

@override
String toString() {
  return 'MyAccessState(status: $status, error: $error, doors: $doors, credentials: $credentials, attempts: $attempts, unavailable: $unavailable)';
}


}

/// @nodoc
abstract mixin class $MyAccessStateCopyWith<$Res>  {
  factory $MyAccessStateCopyWith(MyAccessState value, $Res Function(MyAccessState) _then) = _$MyAccessStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus status, String? error, List<DoorSummary> doors, List<AccessCredential> credentials, List<AccessAttempt> attempts, bool unavailable
});




}
/// @nodoc
class _$MyAccessStateCopyWithImpl<$Res>
    implements $MyAccessStateCopyWith<$Res> {
  _$MyAccessStateCopyWithImpl(this._self, this._then);

  final MyAccessState _self;
  final $Res Function(MyAccessState) _then;

/// Create a copy of MyAccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? error = freezed,Object? doors = null,Object? credentials = null,Object? attempts = null,Object? unavailable = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,doors: null == doors ? _self.doors : doors // ignore: cast_nullable_to_non_nullable
as List<DoorSummary>,credentials: null == credentials ? _self.credentials : credentials // ignore: cast_nullable_to_non_nullable
as List<AccessCredential>,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<AccessAttempt>,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MyAccessState].
extension MyAccessStatePatterns on MyAccessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyAccessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyAccessState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyAccessState value)  $default,){
final _that = this;
switch (_that) {
case _MyAccessState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyAccessState value)?  $default,){
final _that = this;
switch (_that) {
case _MyAccessState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus status,  String? error,  List<DoorSummary> doors,  List<AccessCredential> credentials,  List<AccessAttempt> attempts,  bool unavailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyAccessState() when $default != null:
return $default(_that.status,_that.error,_that.doors,_that.credentials,_that.attempts,_that.unavailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus status,  String? error,  List<DoorSummary> doors,  List<AccessCredential> credentials,  List<AccessAttempt> attempts,  bool unavailable)  $default,) {final _that = this;
switch (_that) {
case _MyAccessState():
return $default(_that.status,_that.error,_that.doors,_that.credentials,_that.attempts,_that.unavailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus status,  String? error,  List<DoorSummary> doors,  List<AccessCredential> credentials,  List<AccessAttempt> attempts,  bool unavailable)?  $default,) {final _that = this;
switch (_that) {
case _MyAccessState() when $default != null:
return $default(_that.status,_that.error,_that.doors,_that.credentials,_that.attempts,_that.unavailable);case _:
  return null;

}
}

}

/// @nodoc


class _MyAccessState implements MyAccessState {
  const _MyAccessState({this.status = LoadStatus.loading, this.error, final  List<DoorSummary> doors = const <DoorSummary>[], final  List<AccessCredential> credentials = const <AccessCredential>[], final  List<AccessAttempt> attempts = const <AccessAttempt>[], this.unavailable = false}): _doors = doors,_credentials = credentials,_attempts = attempts;
  

@override@JsonKey() final  LoadStatus status;
@override final  String? error;
 final  List<DoorSummary> _doors;
@override@JsonKey() List<DoorSummary> get doors {
  if (_doors is EqualUnmodifiableListView) return _doors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_doors);
}

 final  List<AccessCredential> _credentials;
@override@JsonKey() List<AccessCredential> get credentials {
  if (_credentials is EqualUnmodifiableListView) return _credentials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_credentials);
}

 final  List<AccessAttempt> _attempts;
@override@JsonKey() List<AccessAttempt> get attempts {
  if (_attempts is EqualUnmodifiableListView) return _attempts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attempts);
}

/// La API no expone `/access/me` (fake API).
@override@JsonKey() final  bool unavailable;

/// Create a copy of MyAccessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyAccessStateCopyWith<_MyAccessState> get copyWith => __$MyAccessStateCopyWithImpl<_MyAccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyAccessState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._doors, _doors)&&const DeepCollectionEquality().equals(other._credentials, _credentials)&&const DeepCollectionEquality().equals(other._attempts, _attempts)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,const DeepCollectionEquality().hash(_doors),const DeepCollectionEquality().hash(_credentials),const DeepCollectionEquality().hash(_attempts),unavailable);

@override
String toString() {
  return 'MyAccessState(status: $status, error: $error, doors: $doors, credentials: $credentials, attempts: $attempts, unavailable: $unavailable)';
}


}

/// @nodoc
abstract mixin class _$MyAccessStateCopyWith<$Res> implements $MyAccessStateCopyWith<$Res> {
  factory _$MyAccessStateCopyWith(_MyAccessState value, $Res Function(_MyAccessState) _then) = __$MyAccessStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus status, String? error, List<DoorSummary> doors, List<AccessCredential> credentials, List<AccessAttempt> attempts, bool unavailable
});




}
/// @nodoc
class __$MyAccessStateCopyWithImpl<$Res>
    implements _$MyAccessStateCopyWith<$Res> {
  __$MyAccessStateCopyWithImpl(this._self, this._then);

  final _MyAccessState _self;
  final $Res Function(_MyAccessState) _then;

/// Create a copy of MyAccessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? error = freezed,Object? doors = null,Object? credentials = null,Object? attempts = null,Object? unavailable = null,}) {
  return _then(_MyAccessState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,doors: null == doors ? _self._doors : doors // ignore: cast_nullable_to_non_nullable
as List<DoorSummary>,credentials: null == credentials ? _self._credentials : credentials // ignore: cast_nullable_to_non_nullable
as List<AccessCredential>,attempts: null == attempts ? _self._attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<AccessAttempt>,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
