// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthDataDto {

 String? get accessToken; String? get accessTokenExpiresAt; String? get refreshToken; UserDto? get user; bool? get mfaRequired; bool? get mfaSetupRequired; String? get mfaTicket; List<String>? get recoveryCodes;
/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthDataDtoCopyWith<AuthDataDto> get copyWith => _$AuthDataDtoCopyWithImpl<AuthDataDto>(this as AuthDataDto, _$identity);

  /// Serializes this AuthDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthDataDto&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.accessTokenExpiresAt, accessTokenExpiresAt) || other.accessTokenExpiresAt == accessTokenExpiresAt)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user)&&(identical(other.mfaRequired, mfaRequired) || other.mfaRequired == mfaRequired)&&(identical(other.mfaSetupRequired, mfaSetupRequired) || other.mfaSetupRequired == mfaSetupRequired)&&(identical(other.mfaTicket, mfaTicket) || other.mfaTicket == mfaTicket)&&const DeepCollectionEquality().equals(other.recoveryCodes, recoveryCodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,accessTokenExpiresAt,refreshToken,user,mfaRequired,mfaSetupRequired,mfaTicket,const DeepCollectionEquality().hash(recoveryCodes));

@override
String toString() {
  return 'AuthDataDto(accessToken: $accessToken, accessTokenExpiresAt: $accessTokenExpiresAt, refreshToken: $refreshToken, user: $user, mfaRequired: $mfaRequired, mfaSetupRequired: $mfaSetupRequired, mfaTicket: $mfaTicket, recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class $AuthDataDtoCopyWith<$Res>  {
  factory $AuthDataDtoCopyWith(AuthDataDto value, $Res Function(AuthDataDto) _then) = _$AuthDataDtoCopyWithImpl;
@useResult
$Res call({
 String? accessToken, String? accessTokenExpiresAt, String? refreshToken, UserDto? user, bool? mfaRequired, bool? mfaSetupRequired, String? mfaTicket, List<String>? recoveryCodes
});


$UserDtoCopyWith<$Res>? get user;

}
/// @nodoc
class _$AuthDataDtoCopyWithImpl<$Res>
    implements $AuthDataDtoCopyWith<$Res> {
  _$AuthDataDtoCopyWithImpl(this._self, this._then);

  final AuthDataDto _self;
  final $Res Function(AuthDataDto) _then;

/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = freezed,Object? accessTokenExpiresAt = freezed,Object? refreshToken = freezed,Object? user = freezed,Object? mfaRequired = freezed,Object? mfaSetupRequired = freezed,Object? mfaTicket = freezed,Object? recoveryCodes = freezed,}) {
  return _then(_self.copyWith(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,accessTokenExpiresAt: freezed == accessTokenExpiresAt ? _self.accessTokenExpiresAt : accessTokenExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDto?,mfaRequired: freezed == mfaRequired ? _self.mfaRequired : mfaRequired // ignore: cast_nullable_to_non_nullable
as bool?,mfaSetupRequired: freezed == mfaSetupRequired ? _self.mfaSetupRequired : mfaSetupRequired // ignore: cast_nullable_to_non_nullable
as bool?,mfaTicket: freezed == mfaTicket ? _self.mfaTicket : mfaTicket // ignore: cast_nullable_to_non_nullable
as String?,recoveryCodes: freezed == recoveryCodes ? _self.recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthDataDto].
extension AuthDataDtoPatterns on AuthDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthDataDto value)  $default,){
final _that = this;
switch (_that) {
case _AuthDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _AuthDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accessToken,  String? accessTokenExpiresAt,  String? refreshToken,  UserDto? user,  bool? mfaRequired,  bool? mfaSetupRequired,  String? mfaTicket,  List<String>? recoveryCodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthDataDto() when $default != null:
return $default(_that.accessToken,_that.accessTokenExpiresAt,_that.refreshToken,_that.user,_that.mfaRequired,_that.mfaSetupRequired,_that.mfaTicket,_that.recoveryCodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accessToken,  String? accessTokenExpiresAt,  String? refreshToken,  UserDto? user,  bool? mfaRequired,  bool? mfaSetupRequired,  String? mfaTicket,  List<String>? recoveryCodes)  $default,) {final _that = this;
switch (_that) {
case _AuthDataDto():
return $default(_that.accessToken,_that.accessTokenExpiresAt,_that.refreshToken,_that.user,_that.mfaRequired,_that.mfaSetupRequired,_that.mfaTicket,_that.recoveryCodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accessToken,  String? accessTokenExpiresAt,  String? refreshToken,  UserDto? user,  bool? mfaRequired,  bool? mfaSetupRequired,  String? mfaTicket,  List<String>? recoveryCodes)?  $default,) {final _that = this;
switch (_that) {
case _AuthDataDto() when $default != null:
return $default(_that.accessToken,_that.accessTokenExpiresAt,_that.refreshToken,_that.user,_that.mfaRequired,_that.mfaSetupRequired,_that.mfaTicket,_that.recoveryCodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthDataDto implements AuthDataDto {
  const _AuthDataDto({this.accessToken, this.accessTokenExpiresAt, this.refreshToken, this.user, this.mfaRequired, this.mfaSetupRequired, this.mfaTicket, final  List<String>? recoveryCodes}): _recoveryCodes = recoveryCodes;
  factory _AuthDataDto.fromJson(Map<String, dynamic> json) => _$AuthDataDtoFromJson(json);

@override final  String? accessToken;
@override final  String? accessTokenExpiresAt;
@override final  String? refreshToken;
@override final  UserDto? user;
@override final  bool? mfaRequired;
@override final  bool? mfaSetupRequired;
@override final  String? mfaTicket;
 final  List<String>? _recoveryCodes;
@override List<String>? get recoveryCodes {
  final value = _recoveryCodes;
  if (value == null) return null;
  if (_recoveryCodes is EqualUnmodifiableListView) return _recoveryCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthDataDtoCopyWith<_AuthDataDto> get copyWith => __$AuthDataDtoCopyWithImpl<_AuthDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthDataDto&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.accessTokenExpiresAt, accessTokenExpiresAt) || other.accessTokenExpiresAt == accessTokenExpiresAt)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user)&&(identical(other.mfaRequired, mfaRequired) || other.mfaRequired == mfaRequired)&&(identical(other.mfaSetupRequired, mfaSetupRequired) || other.mfaSetupRequired == mfaSetupRequired)&&(identical(other.mfaTicket, mfaTicket) || other.mfaTicket == mfaTicket)&&const DeepCollectionEquality().equals(other._recoveryCodes, _recoveryCodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,accessTokenExpiresAt,refreshToken,user,mfaRequired,mfaSetupRequired,mfaTicket,const DeepCollectionEquality().hash(_recoveryCodes));

@override
String toString() {
  return 'AuthDataDto(accessToken: $accessToken, accessTokenExpiresAt: $accessTokenExpiresAt, refreshToken: $refreshToken, user: $user, mfaRequired: $mfaRequired, mfaSetupRequired: $mfaSetupRequired, mfaTicket: $mfaTicket, recoveryCodes: $recoveryCodes)';
}


}

/// @nodoc
abstract mixin class _$AuthDataDtoCopyWith<$Res> implements $AuthDataDtoCopyWith<$Res> {
  factory _$AuthDataDtoCopyWith(_AuthDataDto value, $Res Function(_AuthDataDto) _then) = __$AuthDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String? accessToken, String? accessTokenExpiresAt, String? refreshToken, UserDto? user, bool? mfaRequired, bool? mfaSetupRequired, String? mfaTicket, List<String>? recoveryCodes
});


@override $UserDtoCopyWith<$Res>? get user;

}
/// @nodoc
class __$AuthDataDtoCopyWithImpl<$Res>
    implements _$AuthDataDtoCopyWith<$Res> {
  __$AuthDataDtoCopyWithImpl(this._self, this._then);

  final _AuthDataDto _self;
  final $Res Function(_AuthDataDto) _then;

/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = freezed,Object? accessTokenExpiresAt = freezed,Object? refreshToken = freezed,Object? user = freezed,Object? mfaRequired = freezed,Object? mfaSetupRequired = freezed,Object? mfaTicket = freezed,Object? recoveryCodes = freezed,}) {
  return _then(_AuthDataDto(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,accessTokenExpiresAt: freezed == accessTokenExpiresAt ? _self.accessTokenExpiresAt : accessTokenExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDto?,mfaRequired: freezed == mfaRequired ? _self.mfaRequired : mfaRequired // ignore: cast_nullable_to_non_nullable
as bool?,mfaSetupRequired: freezed == mfaSetupRequired ? _self.mfaSetupRequired : mfaSetupRequired // ignore: cast_nullable_to_non_nullable
as bool?,mfaTicket: freezed == mfaTicket ? _self.mfaTicket : mfaTicket // ignore: cast_nullable_to_non_nullable
as String?,recoveryCodes: freezed == recoveryCodes ? _self._recoveryCodes : recoveryCodes // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of AuthDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
