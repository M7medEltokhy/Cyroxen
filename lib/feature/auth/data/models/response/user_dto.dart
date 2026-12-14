import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @Default('') String email,
    String? displayName,
    String? photoUrl,
    String? role,
    @Default(false) bool mfaEnabled,
    // Kept as text and parsed in the mapper: the server sends 7 fractional
    // digits, so parsing is done defensively with tryParse.
    String? lastLoginAt,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
