// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pay_debt_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PayDebtState {

 Debt get debt; PaymentMethod get method; bool get submitting; String? get error;/// Respuesta del servidor: `CONFIRMED`, `REJECTED` (con mensaje) o en revisión.
 Payment? get result;
/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayDebtStateCopyWith<PayDebtState> get copyWith => _$PayDebtStateCopyWithImpl<PayDebtState>(this as PayDebtState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayDebtState&&(identical(other.debt, debt) || other.debt == debt)&&(identical(other.method, method) || other.method == method)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.error, error) || other.error == error)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,debt,method,submitting,error,result);

@override
String toString() {
  return 'PayDebtState(debt: $debt, method: $method, submitting: $submitting, error: $error, result: $result)';
}


}

/// @nodoc
abstract mixin class $PayDebtStateCopyWith<$Res>  {
  factory $PayDebtStateCopyWith(PayDebtState value, $Res Function(PayDebtState) _then) = _$PayDebtStateCopyWithImpl;
@useResult
$Res call({
 Debt debt, PaymentMethod method, bool submitting, String? error, Payment? result
});


$DebtCopyWith<$Res> get debt;$PaymentCopyWith<$Res>? get result;

}
/// @nodoc
class _$PayDebtStateCopyWithImpl<$Res>
    implements $PayDebtStateCopyWith<$Res> {
  _$PayDebtStateCopyWithImpl(this._self, this._then);

  final PayDebtState _self;
  final $Res Function(PayDebtState) _then;

/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? debt = null,Object? method = null,Object? submitting = null,Object? error = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
debt: null == debt ? _self.debt : debt // ignore: cast_nullable_to_non_nullable
as Debt,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Payment?,
  ));
}
/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebtCopyWith<$Res> get debt {
  
  return $DebtCopyWith<$Res>(_self.debt, (value) {
    return _then(_self.copyWith(debt: value));
  });
}/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $PaymentCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [PayDebtState].
extension PayDebtStatePatterns on PayDebtState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayDebtState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayDebtState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayDebtState value)  $default,){
final _that = this;
switch (_that) {
case _PayDebtState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayDebtState value)?  $default,){
final _that = this;
switch (_that) {
case _PayDebtState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Debt debt,  PaymentMethod method,  bool submitting,  String? error,  Payment? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayDebtState() when $default != null:
return $default(_that.debt,_that.method,_that.submitting,_that.error,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Debt debt,  PaymentMethod method,  bool submitting,  String? error,  Payment? result)  $default,) {final _that = this;
switch (_that) {
case _PayDebtState():
return $default(_that.debt,_that.method,_that.submitting,_that.error,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Debt debt,  PaymentMethod method,  bool submitting,  String? error,  Payment? result)?  $default,) {final _that = this;
switch (_that) {
case _PayDebtState() when $default != null:
return $default(_that.debt,_that.method,_that.submitting,_that.error,_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _PayDebtState extends PayDebtState {
  const _PayDebtState({required this.debt, this.method = PaymentMethod.culqi, this.submitting = false, this.error, this.result}): super._();
  

@override final  Debt debt;
@override@JsonKey() final  PaymentMethod method;
@override@JsonKey() final  bool submitting;
@override final  String? error;
/// Respuesta del servidor: `CONFIRMED`, `REJECTED` (con mensaje) o en revisión.
@override final  Payment? result;

/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayDebtStateCopyWith<_PayDebtState> get copyWith => __$PayDebtStateCopyWithImpl<_PayDebtState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayDebtState&&(identical(other.debt, debt) || other.debt == debt)&&(identical(other.method, method) || other.method == method)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.error, error) || other.error == error)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,debt,method,submitting,error,result);

@override
String toString() {
  return 'PayDebtState(debt: $debt, method: $method, submitting: $submitting, error: $error, result: $result)';
}


}

/// @nodoc
abstract mixin class _$PayDebtStateCopyWith<$Res> implements $PayDebtStateCopyWith<$Res> {
  factory _$PayDebtStateCopyWith(_PayDebtState value, $Res Function(_PayDebtState) _then) = __$PayDebtStateCopyWithImpl;
@override @useResult
$Res call({
 Debt debt, PaymentMethod method, bool submitting, String? error, Payment? result
});


@override $DebtCopyWith<$Res> get debt;@override $PaymentCopyWith<$Res>? get result;

}
/// @nodoc
class __$PayDebtStateCopyWithImpl<$Res>
    implements _$PayDebtStateCopyWith<$Res> {
  __$PayDebtStateCopyWithImpl(this._self, this._then);

  final _PayDebtState _self;
  final $Res Function(_PayDebtState) _then;

/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? debt = null,Object? method = null,Object? submitting = null,Object? error = freezed,Object? result = freezed,}) {
  return _then(_PayDebtState(
debt: null == debt ? _self.debt : debt // ignore: cast_nullable_to_non_nullable
as Debt,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Payment?,
  ));
}

/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebtCopyWith<$Res> get debt {
  
  return $DebtCopyWith<$Res>(_self.debt, (value) {
    return _then(_self.copyWith(debt: value));
  });
}/// Create a copy of PayDebtState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $PaymentCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
