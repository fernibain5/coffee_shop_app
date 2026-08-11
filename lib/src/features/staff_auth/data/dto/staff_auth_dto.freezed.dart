// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StaffTokenDto _$StaffTokenDtoFromJson(Map<String, dynamic> json) {
  return _StaffTokenDto.fromJson(json);
}

/// @nodoc
mixin _$StaffTokenDto {
  String get accessToken => throw _privateConstructorUsedError;

  /// Serializes this StaffTokenDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StaffTokenDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffTokenDtoCopyWith<StaffTokenDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffTokenDtoCopyWith<$Res> {
  factory $StaffTokenDtoCopyWith(
          StaffTokenDto value, $Res Function(StaffTokenDto) then) =
      _$StaffTokenDtoCopyWithImpl<$Res, StaffTokenDto>;
  @useResult
  $Res call({String accessToken});
}

/// @nodoc
class _$StaffTokenDtoCopyWithImpl<$Res, $Val extends StaffTokenDto>
    implements $StaffTokenDtoCopyWith<$Res> {
  _$StaffTokenDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffTokenDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffTokenDtoImplCopyWith<$Res>
    implements $StaffTokenDtoCopyWith<$Res> {
  factory _$$StaffTokenDtoImplCopyWith(
          _$StaffTokenDtoImpl value, $Res Function(_$StaffTokenDtoImpl) then) =
      __$$StaffTokenDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String accessToken});
}

/// @nodoc
class __$$StaffTokenDtoImplCopyWithImpl<$Res>
    extends _$StaffTokenDtoCopyWithImpl<$Res, _$StaffTokenDtoImpl>
    implements _$$StaffTokenDtoImplCopyWith<$Res> {
  __$$StaffTokenDtoImplCopyWithImpl(
      _$StaffTokenDtoImpl _value, $Res Function(_$StaffTokenDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffTokenDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
  }) {
    return _then(_$StaffTokenDtoImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StaffTokenDtoImpl extends _StaffTokenDto {
  const _$StaffTokenDtoImpl({required this.accessToken}) : super._();

  factory _$StaffTokenDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StaffTokenDtoImplFromJson(json);

  @override
  final String accessToken;

  @override
  String toString() {
    return 'StaffTokenDto(accessToken: $accessToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffTokenDtoImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken);

  /// Create a copy of StaffTokenDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffTokenDtoImplCopyWith<_$StaffTokenDtoImpl> get copyWith =>
      __$$StaffTokenDtoImplCopyWithImpl<_$StaffTokenDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StaffTokenDtoImplToJson(
      this,
    );
  }
}

abstract class _StaffTokenDto extends StaffTokenDto {
  const factory _StaffTokenDto({required final String accessToken}) =
      _$StaffTokenDtoImpl;
  const _StaffTokenDto._() : super._();

  factory _StaffTokenDto.fromJson(Map<String, dynamic> json) =
      _$StaffTokenDtoImpl.fromJson;

  @override
  String get accessToken;

  /// Create a copy of StaffTokenDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffTokenDtoImplCopyWith<_$StaffTokenDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StaffUserDto _$StaffUserDtoFromJson(Map<String, dynamic> json) {
  return _StaffUserDto.fromJson(json);
}

/// @nodoc
mixin _$StaffUserDto {
  String get id => throw _privateConstructorUsedError;
  String? get tenantId => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this StaffUserDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StaffUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffUserDtoCopyWith<StaffUserDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffUserDtoCopyWith<$Res> {
  factory $StaffUserDtoCopyWith(
          StaffUserDto value, $Res Function(StaffUserDto) then) =
      _$StaffUserDtoCopyWithImpl<$Res, StaffUserDto>;
  @useResult
  $Res call(
      {String id,
      String? tenantId,
      String? storeId,
      String email,
      String name,
      String role,
      bool isActive});
}

/// @nodoc
class _$StaffUserDtoCopyWithImpl<$Res, $Val extends StaffUserDto>
    implements $StaffUserDtoCopyWith<$Res> {
  _$StaffUserDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tenantId = freezed,
    Object? storeId = freezed,
    Object? email = null,
    Object? name = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tenantId: freezed == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String?,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffUserDtoImplCopyWith<$Res>
    implements $StaffUserDtoCopyWith<$Res> {
  factory _$$StaffUserDtoImplCopyWith(
          _$StaffUserDtoImpl value, $Res Function(_$StaffUserDtoImpl) then) =
      __$$StaffUserDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? tenantId,
      String? storeId,
      String email,
      String name,
      String role,
      bool isActive});
}

/// @nodoc
class __$$StaffUserDtoImplCopyWithImpl<$Res>
    extends _$StaffUserDtoCopyWithImpl<$Res, _$StaffUserDtoImpl>
    implements _$$StaffUserDtoImplCopyWith<$Res> {
  __$$StaffUserDtoImplCopyWithImpl(
      _$StaffUserDtoImpl _value, $Res Function(_$StaffUserDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tenantId = freezed,
    Object? storeId = freezed,
    Object? email = null,
    Object? name = null,
    Object? role = null,
    Object? isActive = null,
  }) {
    return _then(_$StaffUserDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tenantId: freezed == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String?,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StaffUserDtoImpl extends _StaffUserDto {
  const _$StaffUserDtoImpl(
      {required this.id,
      this.tenantId,
      this.storeId,
      required this.email,
      required this.name,
      required this.role,
      required this.isActive})
      : super._();

  factory _$StaffUserDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StaffUserDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String? tenantId;
  @override
  final String? storeId;
  @override
  final String email;
  @override
  final String name;
  @override
  final String role;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'StaffUserDto(id: $id, tenantId: $tenantId, storeId: $storeId, email: $email, name: $name, role: $role, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffUserDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tenantId, tenantId) ||
                other.tenantId == tenantId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, tenantId, storeId, email, name, role, isActive);

  /// Create a copy of StaffUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffUserDtoImplCopyWith<_$StaffUserDtoImpl> get copyWith =>
      __$$StaffUserDtoImplCopyWithImpl<_$StaffUserDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StaffUserDtoImplToJson(
      this,
    );
  }
}

abstract class _StaffUserDto extends StaffUserDto {
  const factory _StaffUserDto(
      {required final String id,
      final String? tenantId,
      final String? storeId,
      required final String email,
      required final String name,
      required final String role,
      required final bool isActive}) = _$StaffUserDtoImpl;
  const _StaffUserDto._() : super._();

  factory _StaffUserDto.fromJson(Map<String, dynamic> json) =
      _$StaffUserDtoImpl.fromJson;

  @override
  String get id;
  @override
  String? get tenantId;
  @override
  String? get storeId;
  @override
  String get email;
  @override
  String get name;
  @override
  String get role;
  @override
  bool get isActive;

  /// Create a copy of StaffUserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffUserDtoImplCopyWith<_$StaffUserDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StaffLoginDto _$StaffLoginDtoFromJson(Map<String, dynamic> json) {
  return _StaffLoginDto.fromJson(json);
}

/// @nodoc
mixin _$StaffLoginDto {
  String? get tenantSlug => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  /// Serializes this StaffLoginDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StaffLoginDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffLoginDtoCopyWith<StaffLoginDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffLoginDtoCopyWith<$Res> {
  factory $StaffLoginDtoCopyWith(
          StaffLoginDto value, $Res Function(StaffLoginDto) then) =
      _$StaffLoginDtoCopyWithImpl<$Res, StaffLoginDto>;
  @useResult
  $Res call({String? tenantSlug, String email, String password});
}

/// @nodoc
class _$StaffLoginDtoCopyWithImpl<$Res, $Val extends StaffLoginDto>
    implements $StaffLoginDtoCopyWith<$Res> {
  _$StaffLoginDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffLoginDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tenantSlug = freezed,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      tenantSlug: freezed == tenantSlug
          ? _value.tenantSlug
          : tenantSlug // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffLoginDtoImplCopyWith<$Res>
    implements $StaffLoginDtoCopyWith<$Res> {
  factory _$$StaffLoginDtoImplCopyWith(
          _$StaffLoginDtoImpl value, $Res Function(_$StaffLoginDtoImpl) then) =
      __$$StaffLoginDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? tenantSlug, String email, String password});
}

/// @nodoc
class __$$StaffLoginDtoImplCopyWithImpl<$Res>
    extends _$StaffLoginDtoCopyWithImpl<$Res, _$StaffLoginDtoImpl>
    implements _$$StaffLoginDtoImplCopyWith<$Res> {
  __$$StaffLoginDtoImplCopyWithImpl(
      _$StaffLoginDtoImpl _value, $Res Function(_$StaffLoginDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffLoginDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tenantSlug = freezed,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$StaffLoginDtoImpl(
      tenantSlug: freezed == tenantSlug
          ? _value.tenantSlug
          : tenantSlug // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StaffLoginDtoImpl implements _StaffLoginDto {
  const _$StaffLoginDtoImpl(
      {this.tenantSlug, required this.email, required this.password});

  factory _$StaffLoginDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StaffLoginDtoImplFromJson(json);

  @override
  final String? tenantSlug;
  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'StaffLoginDto(tenantSlug: $tenantSlug, email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffLoginDtoImpl &&
            (identical(other.tenantSlug, tenantSlug) ||
                other.tenantSlug == tenantSlug) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, tenantSlug, email, password);

  /// Create a copy of StaffLoginDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffLoginDtoImplCopyWith<_$StaffLoginDtoImpl> get copyWith =>
      __$$StaffLoginDtoImplCopyWithImpl<_$StaffLoginDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StaffLoginDtoImplToJson(
      this,
    );
  }
}

abstract class _StaffLoginDto implements StaffLoginDto {
  const factory _StaffLoginDto(
      {final String? tenantSlug,
      required final String email,
      required final String password}) = _$StaffLoginDtoImpl;

  factory _StaffLoginDto.fromJson(Map<String, dynamic> json) =
      _$StaffLoginDtoImpl.fromJson;

  @override
  String? get tenantSlug;
  @override
  String get email;
  @override
  String get password;

  /// Create a copy of StaffLoginDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffLoginDtoImplCopyWith<_$StaffLoginDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
