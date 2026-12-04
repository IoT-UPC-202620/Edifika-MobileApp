// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_participants_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReservationParticipantsState {

 LoadStatus get status; String? get error; DoorReservation? get reservation;/// Participantes con autorización vigente (las revocadas no se muestran).
 List<ReservationAuthorization> get participants;/// Usuarios del IAM por id, para mostrar nombres. Vacío si el IAM no responde.
 Map<int, UserProfile> get users;/// Usuario que se está agregando o quitando.
 int? get busyUserId;/// Resultado de la última acción, para un SnackBar.
 String? get message;
/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationParticipantsStateCopyWith<ReservationParticipantsState> get copyWith => _$ReservationParticipantsStateCopyWithImpl<ReservationParticipantsState>(this as ReservationParticipantsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationParticipantsState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.reservation, reservation) || other.reservation == reservation)&&const DeepCollectionEquality().equals(other.participants, participants)&&const DeepCollectionEquality().equals(other.users, users)&&(identical(other.busyUserId, busyUserId) || other.busyUserId == busyUserId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,reservation,const DeepCollectionEquality().hash(participants),const DeepCollectionEquality().hash(users),busyUserId,message);

@override
String toString() {
  return 'ReservationParticipantsState(status: $status, error: $error, reservation: $reservation, participants: $participants, users: $users, busyUserId: $busyUserId, message: $message)';
}


}

/// @nodoc
abstract mixin class $ReservationParticipantsStateCopyWith<$Res>  {
  factory $ReservationParticipantsStateCopyWith(ReservationParticipantsState value, $Res Function(ReservationParticipantsState) _then) = _$ReservationParticipantsStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus status, String? error, DoorReservation? reservation, List<ReservationAuthorization> participants, Map<int, UserProfile> users, int? busyUserId, String? message
});


$DoorReservationCopyWith<$Res>? get reservation;

}
/// @nodoc
class _$ReservationParticipantsStateCopyWithImpl<$Res>
    implements $ReservationParticipantsStateCopyWith<$Res> {
  _$ReservationParticipantsStateCopyWithImpl(this._self, this._then);

  final ReservationParticipantsState _self;
  final $Res Function(ReservationParticipantsState) _then;

/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? error = freezed,Object? reservation = freezed,Object? participants = null,Object? users = null,Object? busyUserId = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,reservation: freezed == reservation ? _self.reservation : reservation // ignore: cast_nullable_to_non_nullable
as DoorReservation?,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<ReservationAuthorization>,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as Map<int, UserProfile>,busyUserId: freezed == busyUserId ? _self.busyUserId : busyUserId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoorReservationCopyWith<$Res>? get reservation {
    if (_self.reservation == null) {
    return null;
  }

  return $DoorReservationCopyWith<$Res>(_self.reservation!, (value) {
    return _then(_self.copyWith(reservation: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReservationParticipantsState].
extension ReservationParticipantsStatePatterns on ReservationParticipantsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationParticipantsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationParticipantsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationParticipantsState value)  $default,){
final _that = this;
switch (_that) {
case _ReservationParticipantsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationParticipantsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationParticipantsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus status,  String? error,  DoorReservation? reservation,  List<ReservationAuthorization> participants,  Map<int, UserProfile> users,  int? busyUserId,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationParticipantsState() when $default != null:
return $default(_that.status,_that.error,_that.reservation,_that.participants,_that.users,_that.busyUserId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus status,  String? error,  DoorReservation? reservation,  List<ReservationAuthorization> participants,  Map<int, UserProfile> users,  int? busyUserId,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ReservationParticipantsState():
return $default(_that.status,_that.error,_that.reservation,_that.participants,_that.users,_that.busyUserId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus status,  String? error,  DoorReservation? reservation,  List<ReservationAuthorization> participants,  Map<int, UserProfile> users,  int? busyUserId,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ReservationParticipantsState() when $default != null:
return $default(_that.status,_that.error,_that.reservation,_that.participants,_that.users,_that.busyUserId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ReservationParticipantsState extends ReservationParticipantsState {
  const _ReservationParticipantsState({this.status = LoadStatus.loading, this.error, this.reservation, final  List<ReservationAuthorization> participants = const <ReservationAuthorization>[], final  Map<int, UserProfile> users = const <int, UserProfile>{}, this.busyUserId, this.message}): _participants = participants,_users = users,super._();
  

@override@JsonKey() final  LoadStatus status;
@override final  String? error;
@override final  DoorReservation? reservation;
/// Participantes con autorización vigente (las revocadas no se muestran).
 final  List<ReservationAuthorization> _participants;
/// Participantes con autorización vigente (las revocadas no se muestran).
@override@JsonKey() List<ReservationAuthorization> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

/// Usuarios del IAM por id, para mostrar nombres. Vacío si el IAM no responde.
 final  Map<int, UserProfile> _users;
/// Usuarios del IAM por id, para mostrar nombres. Vacío si el IAM no responde.
@override@JsonKey() Map<int, UserProfile> get users {
  if (_users is EqualUnmodifiableMapView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_users);
}

/// Usuario que se está agregando o quitando.
@override final  int? busyUserId;
/// Resultado de la última acción, para un SnackBar.
@override final  String? message;

/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationParticipantsStateCopyWith<_ReservationParticipantsState> get copyWith => __$ReservationParticipantsStateCopyWithImpl<_ReservationParticipantsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationParticipantsState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.reservation, reservation) || other.reservation == reservation)&&const DeepCollectionEquality().equals(other._participants, _participants)&&const DeepCollectionEquality().equals(other._users, _users)&&(identical(other.busyUserId, busyUserId) || other.busyUserId == busyUserId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,reservation,const DeepCollectionEquality().hash(_participants),const DeepCollectionEquality().hash(_users),busyUserId,message);

@override
String toString() {
  return 'ReservationParticipantsState(status: $status, error: $error, reservation: $reservation, participants: $participants, users: $users, busyUserId: $busyUserId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ReservationParticipantsStateCopyWith<$Res> implements $ReservationParticipantsStateCopyWith<$Res> {
  factory _$ReservationParticipantsStateCopyWith(_ReservationParticipantsState value, $Res Function(_ReservationParticipantsState) _then) = __$ReservationParticipantsStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus status, String? error, DoorReservation? reservation, List<ReservationAuthorization> participants, Map<int, UserProfile> users, int? busyUserId, String? message
});


@override $DoorReservationCopyWith<$Res>? get reservation;

}
/// @nodoc
class __$ReservationParticipantsStateCopyWithImpl<$Res>
    implements _$ReservationParticipantsStateCopyWith<$Res> {
  __$ReservationParticipantsStateCopyWithImpl(this._self, this._then);

  final _ReservationParticipantsState _self;
  final $Res Function(_ReservationParticipantsState) _then;

/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? error = freezed,Object? reservation = freezed,Object? participants = null,Object? users = null,Object? busyUserId = freezed,Object? message = freezed,}) {
  return _then(_ReservationParticipantsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,reservation: freezed == reservation ? _self.reservation : reservation // ignore: cast_nullable_to_non_nullable
as DoorReservation?,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<ReservationAuthorization>,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as Map<int, UserProfile>,busyUserId: freezed == busyUserId ? _self.busyUserId : busyUserId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReservationParticipantsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoorReservationCopyWith<$Res>? get reservation {
    if (_self.reservation == null) {
    return null;
  }

  return $DoorReservationCopyWith<$Res>(_self.reservation!, (value) {
    return _then(_self.copyWith(reservation: value));
  });
}
}

// dart format on
