// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mfa_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MfaState {

 BaseState<AuthResult> get verify; BaseState<MfaSetupInfo> get setupInfo; BaseState<AuthResult> get complete;
/// Create a copy of MfaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaStateCopyWith<MfaState> get copyWith => _$MfaStateCopyWithImpl<MfaState>(this as MfaState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaState&&(identical(other.verify, verify) || other.verify == verify)&&(identical(other.setupInfo, setupInfo) || other.setupInfo == setupInfo)&&(identical(other.complete, complete) || other.complete == complete));
}


@override
int get hashCode => Object.hash(runtimeType,verify,setupInfo,complete);

@override
String toString() {
  return 'MfaState(verify: $verify, setupInfo: $setupInfo, complete: $complete)';
}


}

/// @nodoc
abstract mixin class $MfaStateCopyWith<$Res>  {
  factory $MfaStateCopyWith(MfaState value, $Res Function(MfaState) _then) = _$MfaStateCopyWithImpl;
@useResult
$Res call({
 BaseState<AuthResult> verify, BaseState<MfaSetupInfo> setupInfo, BaseState<AuthResult> complete
});




}
/// @nodoc
class _$MfaStateCopyWithImpl<$Res>
    implements $MfaStateCopyWith<$Res> {
  _$MfaStateCopyWithImpl(this._self, this._then);

  final MfaState _self;
  final $Res Function(MfaState) _then;

/// Create a copy of MfaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? verify = null,Object? setupInfo = null,Object? complete = null,}) {
  return _then(_self.copyWith(
verify: null == verify ? _self.verify : verify // ignore: cast_nullable_to_non_nullable
as BaseState<AuthResult>,setupInfo: null == setupInfo ? _self.setupInfo : setupInfo // ignore: cast_nullable_to_non_nullable
as BaseState<MfaSetupInfo>,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as BaseState<AuthResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [MfaState].
extension MfaStatePatterns on MfaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaState value)  $default,){
final _that = this;
switch (_that) {
case _MfaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaState value)?  $default,){
final _that = this;
switch (_that) {
case _MfaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<AuthResult> verify,  BaseState<MfaSetupInfo> setupInfo,  BaseState<AuthResult> complete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaState() when $default != null:
return $default(_that.verify,_that.setupInfo,_that.complete);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<AuthResult> verify,  BaseState<MfaSetupInfo> setupInfo,  BaseState<AuthResult> complete)  $default,) {final _that = this;
switch (_that) {
case _MfaState():
return $default(_that.verify,_that.setupInfo,_that.complete);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<AuthResult> verify,  BaseState<MfaSetupInfo> setupInfo,  BaseState<AuthResult> complete)?  $default,) {final _that = this;
switch (_that) {
case _MfaState() when $default != null:
return $default(_that.verify,_that.setupInfo,_that.complete);case _:
  return null;

}
}

}

/// @nodoc


class _MfaState implements MfaState {
  const _MfaState({this.verify = const BaseState<AuthResult>.initial(), this.setupInfo = const BaseState<MfaSetupInfo>.initial(), this.complete = const BaseState<AuthResult>.initial()});
  

@override@JsonKey() final  BaseState<AuthResult> verify;
@override@JsonKey() final  BaseState<MfaSetupInfo> setupInfo;
@override@JsonKey() final  BaseState<AuthResult> complete;

/// Create a copy of MfaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaStateCopyWith<_MfaState> get copyWith => __$MfaStateCopyWithImpl<_MfaState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaState&&(identical(other.verify, verify) || other.verify == verify)&&(identical(other.setupInfo, setupInfo) || other.setupInfo == setupInfo)&&(identical(other.complete, complete) || other.complete == complete));
}


@override
int get hashCode => Object.hash(runtimeType,verify,setupInfo,complete);

@override
String toString() {
  return 'MfaState(verify: $verify, setupInfo: $setupInfo, complete: $complete)';
}


}

/// @nodoc
abstract mixin class _$MfaStateCopyWith<$Res> implements $MfaStateCopyWith<$Res> {
  factory _$MfaStateCopyWith(_MfaState value, $Res Function(_MfaState) _then) = __$MfaStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<AuthResult> verify, BaseState<MfaSetupInfo> setupInfo, BaseState<AuthResult> complete
});




}
/// @nodoc
class __$MfaStateCopyWithImpl<$Res>
    implements _$MfaStateCopyWith<$Res> {
  __$MfaStateCopyWithImpl(this._self, this._then);

  final _MfaState _self;
  final $Res Function(_MfaState) _then;

/// Create a copy of MfaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? verify = null,Object? setupInfo = null,Object? complete = null,}) {
  return _then(_MfaState(
verify: null == verify ? _self.verify : verify // ignore: cast_nullable_to_non_nullable
as BaseState<AuthResult>,setupInfo: null == setupInfo ? _self.setupInfo : setupInfo // ignore: cast_nullable_to_non_nullable
as BaseState<MfaSetupInfo>,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as BaseState<AuthResult>,
  ));
}


}

// dart format on
