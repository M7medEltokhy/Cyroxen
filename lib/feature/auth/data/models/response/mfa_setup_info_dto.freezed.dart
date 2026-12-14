// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mfa_setup_info_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MfaSetupInfoDto {

 String get secret; String get otpauthUri;
/// Create a copy of MfaSetupInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaSetupInfoDtoCopyWith<MfaSetupInfoDto> get copyWith => _$MfaSetupInfoDtoCopyWithImpl<MfaSetupInfoDto>(this as MfaSetupInfoDto, _$identity);

  /// Serializes this MfaSetupInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaSetupInfoDto&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.otpauthUri, otpauthUri) || other.otpauthUri == otpauthUri));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,secret,otpauthUri);

@override
String toString() {
  return 'MfaSetupInfoDto(secret: $secret, otpauthUri: $otpauthUri)';
}


}

/// @nodoc
abstract mixin class $MfaSetupInfoDtoCopyWith<$Res>  {
  factory $MfaSetupInfoDtoCopyWith(MfaSetupInfoDto value, $Res Function(MfaSetupInfoDto) _then) = _$MfaSetupInfoDtoCopyWithImpl;
@useResult
$Res call({
 String secret, String otpauthUri
});




}
/// @nodoc
class _$MfaSetupInfoDtoCopyWithImpl<$Res>
    implements $MfaSetupInfoDtoCopyWith<$Res> {
  _$MfaSetupInfoDtoCopyWithImpl(this._self, this._then);

  final MfaSetupInfoDto _self;
  final $Res Function(MfaSetupInfoDto) _then;

/// Create a copy of MfaSetupInfoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? otpauthUri = null,}) {
  return _then(_self.copyWith(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,otpauthUri: null == otpauthUri ? _self.otpauthUri : otpauthUri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MfaSetupInfoDto].
extension MfaSetupInfoDtoPatterns on MfaSetupInfoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaSetupInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaSetupInfoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaSetupInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _MfaSetupInfoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaSetupInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _MfaSetupInfoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  String otpauthUri)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaSetupInfoDto() when $default != null:
return $default(_that.secret,_that.otpauthUri);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  String otpauthUri)  $default,) {final _that = this;
switch (_that) {
case _MfaSetupInfoDto():
return $default(_that.secret,_that.otpauthUri);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  String otpauthUri)?  $default,) {final _that = this;
switch (_that) {
case _MfaSetupInfoDto() when $default != null:
return $default(_that.secret,_that.otpauthUri);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MfaSetupInfoDto implements MfaSetupInfoDto {
  const _MfaSetupInfoDto({required this.secret, required this.otpauthUri});
  factory _MfaSetupInfoDto.fromJson(Map<String, dynamic> json) => _$MfaSetupInfoDtoFromJson(json);

@override final  String secret;
@override final  String otpauthUri;

/// Create a copy of MfaSetupInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaSetupInfoDtoCopyWith<_MfaSetupInfoDto> get copyWith => __$MfaSetupInfoDtoCopyWithImpl<_MfaSetupInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MfaSetupInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaSetupInfoDto&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.otpauthUri, otpauthUri) || other.otpauthUri == otpauthUri));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,secret,otpauthUri);

@override
String toString() {
  return 'MfaSetupInfoDto(secret: $secret, otpauthUri: $otpauthUri)';
}


}

/// @nodoc
abstract mixin class _$MfaSetupInfoDtoCopyWith<$Res> implements $MfaSetupInfoDtoCopyWith<$Res> {
  factory _$MfaSetupInfoDtoCopyWith(_MfaSetupInfoDto value, $Res Function(_MfaSetupInfoDto) _then) = __$MfaSetupInfoDtoCopyWithImpl;
@override @useResult
$Res call({
 String secret, String otpauthUri
});




}
/// @nodoc
class __$MfaSetupInfoDtoCopyWithImpl<$Res>
    implements _$MfaSetupInfoDtoCopyWith<$Res> {
  __$MfaSetupInfoDtoCopyWithImpl(this._self, this._then);

  final _MfaSetupInfoDto _self;
  final $Res Function(_MfaSetupInfoDto) _then;

/// Create a copy of MfaSetupInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? otpauthUri = null,}) {
  return _then(_MfaSetupInfoDto(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,otpauthUri: null == otpauthUri ? _self.otpauthUri : otpauthUri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
