// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_order_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateOrderItemDto _$CreateOrderItemDtoFromJson(Map<String, dynamic> json) {
  return _CreateOrderItemDto.fromJson(json);
}

/// @nodoc
mixin _$CreateOrderItemDto {
  String get productId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  List<String> get modifierOptionIds => throw _privateConstructorUsedError;

  /// Serializes this CreateOrderItemDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateOrderItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateOrderItemDtoCopyWith<CreateOrderItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateOrderItemDtoCopyWith<$Res> {
  factory $CreateOrderItemDtoCopyWith(
          CreateOrderItemDto value, $Res Function(CreateOrderItemDto) then) =
      _$CreateOrderItemDtoCopyWithImpl<$Res, CreateOrderItemDto>;
  @useResult
  $Res call({String productId, int quantity, List<String> modifierOptionIds});
}

/// @nodoc
class _$CreateOrderItemDtoCopyWithImpl<$Res, $Val extends CreateOrderItemDto>
    implements $CreateOrderItemDtoCopyWith<$Res> {
  _$CreateOrderItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateOrderItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? quantity = null,
    Object? modifierOptionIds = null,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      modifierOptionIds: null == modifierOptionIds
          ? _value.modifierOptionIds
          : modifierOptionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateOrderItemDtoImplCopyWith<$Res>
    implements $CreateOrderItemDtoCopyWith<$Res> {
  factory _$$CreateOrderItemDtoImplCopyWith(_$CreateOrderItemDtoImpl value,
          $Res Function(_$CreateOrderItemDtoImpl) then) =
      __$$CreateOrderItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String productId, int quantity, List<String> modifierOptionIds});
}

/// @nodoc
class __$$CreateOrderItemDtoImplCopyWithImpl<$Res>
    extends _$CreateOrderItemDtoCopyWithImpl<$Res, _$CreateOrderItemDtoImpl>
    implements _$$CreateOrderItemDtoImplCopyWith<$Res> {
  __$$CreateOrderItemDtoImplCopyWithImpl(_$CreateOrderItemDtoImpl _value,
      $Res Function(_$CreateOrderItemDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateOrderItemDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? quantity = null,
    Object? modifierOptionIds = null,
  }) {
    return _then(_$CreateOrderItemDtoImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      modifierOptionIds: null == modifierOptionIds
          ? _value._modifierOptionIds
          : modifierOptionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateOrderItemDtoImpl implements _CreateOrderItemDto {
  const _$CreateOrderItemDtoImpl(
      {required this.productId,
      required this.quantity,
      final List<String> modifierOptionIds = const []})
      : _modifierOptionIds = modifierOptionIds;

  factory _$CreateOrderItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateOrderItemDtoImplFromJson(json);

  @override
  final String productId;
  @override
  final int quantity;
  final List<String> _modifierOptionIds;
  @override
  @JsonKey()
  List<String> get modifierOptionIds {
    if (_modifierOptionIds is EqualUnmodifiableListView)
      return _modifierOptionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modifierOptionIds);
  }

  @override
  String toString() {
    return 'CreateOrderItemDto(productId: $productId, quantity: $quantity, modifierOptionIds: $modifierOptionIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateOrderItemDtoImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            const DeepCollectionEquality()
                .equals(other._modifierOptionIds, _modifierOptionIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, productId, quantity,
      const DeepCollectionEquality().hash(_modifierOptionIds));

  /// Create a copy of CreateOrderItemDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateOrderItemDtoImplCopyWith<_$CreateOrderItemDtoImpl> get copyWith =>
      __$$CreateOrderItemDtoImplCopyWithImpl<_$CreateOrderItemDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateOrderItemDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateOrderItemDto implements CreateOrderItemDto {
  const factory _CreateOrderItemDto(
      {required final String productId,
      required final int quantity,
      final List<String> modifierOptionIds}) = _$CreateOrderItemDtoImpl;

  factory _CreateOrderItemDto.fromJson(Map<String, dynamic> json) =
      _$CreateOrderItemDtoImpl.fromJson;

  @override
  String get productId;
  @override
  int get quantity;
  @override
  List<String> get modifierOptionIds;

  /// Create a copy of CreateOrderItemDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateOrderItemDtoImplCopyWith<_$CreateOrderItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateOrderDto _$CreateOrderDtoFromJson(Map<String, dynamic> json) {
  return _CreateOrderDto.fromJson(json);
}

/// @nodoc
mixin _$CreateOrderDto {
  String get storeId => throw _privateConstructorUsedError;
  String get channel => throw _privateConstructorUsedError;
  List<CreateOrderItemDto> get items => throw _privateConstructorUsedError;

  /// Serializes this CreateOrderDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateOrderDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateOrderDtoCopyWith<CreateOrderDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateOrderDtoCopyWith<$Res> {
  factory $CreateOrderDtoCopyWith(
          CreateOrderDto value, $Res Function(CreateOrderDto) then) =
      _$CreateOrderDtoCopyWithImpl<$Res, CreateOrderDto>;
  @useResult
  $Res call({String storeId, String channel, List<CreateOrderItemDto> items});
}

/// @nodoc
class _$CreateOrderDtoCopyWithImpl<$Res, $Val extends CreateOrderDto>
    implements $CreateOrderDtoCopyWith<$Res> {
  _$CreateOrderDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateOrderDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? channel = null,
    Object? items = null,
  }) {
    return _then(_value.copyWith(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      channel: null == channel
          ? _value.channel
          : channel // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CreateOrderItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateOrderDtoImplCopyWith<$Res>
    implements $CreateOrderDtoCopyWith<$Res> {
  factory _$$CreateOrderDtoImplCopyWith(_$CreateOrderDtoImpl value,
          $Res Function(_$CreateOrderDtoImpl) then) =
      __$$CreateOrderDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String storeId, String channel, List<CreateOrderItemDto> items});
}

/// @nodoc
class __$$CreateOrderDtoImplCopyWithImpl<$Res>
    extends _$CreateOrderDtoCopyWithImpl<$Res, _$CreateOrderDtoImpl>
    implements _$$CreateOrderDtoImplCopyWith<$Res> {
  __$$CreateOrderDtoImplCopyWithImpl(
      _$CreateOrderDtoImpl _value, $Res Function(_$CreateOrderDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateOrderDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? channel = null,
    Object? items = null,
  }) {
    return _then(_$CreateOrderDtoImpl(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      channel: null == channel
          ? _value.channel
          : channel // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CreateOrderItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateOrderDtoImpl implements _CreateOrderDto {
  const _$CreateOrderDtoImpl(
      {required this.storeId,
      required this.channel,
      required final List<CreateOrderItemDto> items})
      : _items = items;

  factory _$CreateOrderDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateOrderDtoImplFromJson(json);

  @override
  final String storeId;
  @override
  final String channel;
  final List<CreateOrderItemDto> _items;
  @override
  List<CreateOrderItemDto> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'CreateOrderDto(storeId: $storeId, channel: $channel, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateOrderDtoImpl &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, storeId, channel,
      const DeepCollectionEquality().hash(_items));

  /// Create a copy of CreateOrderDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateOrderDtoImplCopyWith<_$CreateOrderDtoImpl> get copyWith =>
      __$$CreateOrderDtoImplCopyWithImpl<_$CreateOrderDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateOrderDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateOrderDto implements CreateOrderDto {
  const factory _CreateOrderDto(
      {required final String storeId,
      required final String channel,
      required final List<CreateOrderItemDto> items}) = _$CreateOrderDtoImpl;

  factory _CreateOrderDto.fromJson(Map<String, dynamic> json) =
      _$CreateOrderDtoImpl.fromJson;

  @override
  String get storeId;
  @override
  String get channel;
  @override
  List<CreateOrderItemDto> get items;

  /// Create a copy of CreateOrderDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateOrderDtoImplCopyWith<_$CreateOrderDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
