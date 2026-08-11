// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StaffUser {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  StaffRole get role => throw _privateConstructorUsedError;
  String? get tenantId => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Create a copy of StaffUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffUserCopyWith<StaffUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffUserCopyWith<$Res> {
  factory $StaffUserCopyWith(StaffUser value, $Res Function(StaffUser) then) =
      _$StaffUserCopyWithImpl<$Res, StaffUser>;
  @useResult
  $Res call(
      {String id,
      String email,
      String name,
      StaffRole role,
      String? tenantId,
      String? storeId,
      bool isActive});
}

/// @nodoc
class _$StaffUserCopyWithImpl<$Res, $Val extends StaffUser>
    implements $StaffUserCopyWith<$Res> {
  _$StaffUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? name = null,
    Object? role = null,
    Object? tenantId = freezed,
    Object? storeId = freezed,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
              as StaffRole,
      tenantId: freezed == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String?,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffUserImplCopyWith<$Res>
    implements $StaffUserCopyWith<$Res> {
  factory _$$StaffUserImplCopyWith(
          _$StaffUserImpl value, $Res Function(_$StaffUserImpl) then) =
      __$$StaffUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      String name,
      StaffRole role,
      String? tenantId,
      String? storeId,
      bool isActive});
}

/// @nodoc
class __$$StaffUserImplCopyWithImpl<$Res>
    extends _$StaffUserCopyWithImpl<$Res, _$StaffUserImpl>
    implements _$$StaffUserImplCopyWith<$Res> {
  __$$StaffUserImplCopyWithImpl(
      _$StaffUserImpl _value, $Res Function(_$StaffUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? name = null,
    Object? role = null,
    Object? tenantId = freezed,
    Object? storeId = freezed,
    Object? isActive = null,
  }) {
    return _then(_$StaffUserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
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
              as StaffRole,
      tenantId: freezed == tenantId
          ? _value.tenantId
          : tenantId // ignore: cast_nullable_to_non_nullable
              as String?,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$StaffUserImpl implements _StaffUser {
  const _$StaffUserImpl(
      {required this.id,
      required this.email,
      required this.name,
      required this.role,
      this.tenantId,
      this.storeId,
      required this.isActive});

  @override
  final String id;
  @override
  final String email;
  @override
  final String name;
  @override
  final StaffRole role;
  @override
  final String? tenantId;
  @override
  final String? storeId;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'StaffUser(id: $id, email: $email, name: $name, role: $role, tenantId: $tenantId, storeId: $storeId, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.tenantId, tenantId) ||
                other.tenantId == tenantId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, email, name, role, tenantId, storeId, isActive);

  /// Create a copy of StaffUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffUserImplCopyWith<_$StaffUserImpl> get copyWith =>
      __$$StaffUserImplCopyWithImpl<_$StaffUserImpl>(this, _$identity);
}

abstract class _StaffUser implements StaffUser {
  const factory _StaffUser(
      {required final String id,
      required final String email,
      required final String name,
      required final StaffRole role,
      final String? tenantId,
      final String? storeId,
      required final bool isActive}) = _$StaffUserImpl;

  @override
  String get id;
  @override
  String get email;
  @override
  String get name;
  @override
  StaffRole get role;
  @override
  String? get tenantId;
  @override
  String? get storeId;
  @override
  bool get isActive;

  /// Create a copy of StaffUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffUserImplCopyWith<_$StaffUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$StaffToken {
  String get accessToken => throw _privateConstructorUsedError;

  /// Create a copy of StaffToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffTokenCopyWith<StaffToken> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffTokenCopyWith<$Res> {
  factory $StaffTokenCopyWith(
          StaffToken value, $Res Function(StaffToken) then) =
      _$StaffTokenCopyWithImpl<$Res, StaffToken>;
  @useResult
  $Res call({String accessToken});
}

/// @nodoc
class _$StaffTokenCopyWithImpl<$Res, $Val extends StaffToken>
    implements $StaffTokenCopyWith<$Res> {
  _$StaffTokenCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffToken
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
abstract class _$$StaffTokenImplCopyWith<$Res>
    implements $StaffTokenCopyWith<$Res> {
  factory _$$StaffTokenImplCopyWith(
          _$StaffTokenImpl value, $Res Function(_$StaffTokenImpl) then) =
      __$$StaffTokenImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String accessToken});
}

/// @nodoc
class __$$StaffTokenImplCopyWithImpl<$Res>
    extends _$StaffTokenCopyWithImpl<$Res, _$StaffTokenImpl>
    implements _$$StaffTokenImplCopyWith<$Res> {
  __$$StaffTokenImplCopyWithImpl(
      _$StaffTokenImpl _value, $Res Function(_$StaffTokenImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
  }) {
    return _then(_$StaffTokenImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StaffTokenImpl implements _StaffToken {
  const _$StaffTokenImpl({required this.accessToken});

  @override
  final String accessToken;

  @override
  String toString() {
    return 'StaffToken(accessToken: $accessToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffTokenImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken));
  }

  @override
  int get hashCode => Object.hash(runtimeType, accessToken);

  /// Create a copy of StaffToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffTokenImplCopyWith<_$StaffTokenImpl> get copyWith =>
      __$$StaffTokenImplCopyWithImpl<_$StaffTokenImpl>(this, _$identity);
}

abstract class _StaffToken implements StaffToken {
  const factory _StaffToken({required final String accessToken}) =
      _$StaffTokenImpl;

  @override
  String get accessToken;

  /// Create a copy of StaffToken
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffTokenImplCopyWith<_$StaffTokenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
