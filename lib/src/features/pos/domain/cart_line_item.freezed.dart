// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_line_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CartLineItem {
  String get lineId => throw _privateConstructorUsedError;
  ProductModel get product => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  List<String> get selectedOptionIds => throw _privateConstructorUsedError;

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CartLineItemCopyWith<CartLineItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartLineItemCopyWith<$Res> {
  factory $CartLineItemCopyWith(
          CartLineItem value, $Res Function(CartLineItem) then) =
      _$CartLineItemCopyWithImpl<$Res, CartLineItem>;
  @useResult
  $Res call(
      {String lineId,
      ProductModel product,
      int quantity,
      List<String> selectedOptionIds});

  $ProductModelCopyWith<$Res> get product;
}

/// @nodoc
class _$CartLineItemCopyWithImpl<$Res, $Val extends CartLineItem>
    implements $CartLineItemCopyWith<$Res> {
  _$CartLineItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lineId = null,
    Object? product = null,
    Object? quantity = null,
    Object? selectedOptionIds = null,
  }) {
    return _then(_value.copyWith(
      lineId: null == lineId
          ? _value.lineId
          : lineId // ignore: cast_nullable_to_non_nullable
              as String,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductModel,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      selectedOptionIds: null == selectedOptionIds
          ? _value.selectedOptionIds
          : selectedOptionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductModelCopyWith<$Res> get product {
    return $ProductModelCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CartLineItemImplCopyWith<$Res>
    implements $CartLineItemCopyWith<$Res> {
  factory _$$CartLineItemImplCopyWith(
          _$CartLineItemImpl value, $Res Function(_$CartLineItemImpl) then) =
      __$$CartLineItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String lineId,
      ProductModel product,
      int quantity,
      List<String> selectedOptionIds});

  @override
  $ProductModelCopyWith<$Res> get product;
}

/// @nodoc
class __$$CartLineItemImplCopyWithImpl<$Res>
    extends _$CartLineItemCopyWithImpl<$Res, _$CartLineItemImpl>
    implements _$$CartLineItemImplCopyWith<$Res> {
  __$$CartLineItemImplCopyWithImpl(
      _$CartLineItemImpl _value, $Res Function(_$CartLineItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lineId = null,
    Object? product = null,
    Object? quantity = null,
    Object? selectedOptionIds = null,
  }) {
    return _then(_$CartLineItemImpl(
      lineId: null == lineId
          ? _value.lineId
          : lineId // ignore: cast_nullable_to_non_nullable
              as String,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductModel,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      selectedOptionIds: null == selectedOptionIds
          ? _value._selectedOptionIds
          : selectedOptionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$CartLineItemImpl extends _CartLineItem {
  const _$CartLineItemImpl(
      {required this.lineId,
      required this.product,
      required this.quantity,
      final List<String> selectedOptionIds = const []})
      : _selectedOptionIds = selectedOptionIds,
        super._();

  @override
  final String lineId;
  @override
  final ProductModel product;
  @override
  final int quantity;
  final List<String> _selectedOptionIds;
  @override
  @JsonKey()
  List<String> get selectedOptionIds {
    if (_selectedOptionIds is EqualUnmodifiableListView)
      return _selectedOptionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedOptionIds);
  }

  @override
  String toString() {
    return 'CartLineItem(lineId: $lineId, product: $product, quantity: $quantity, selectedOptionIds: $selectedOptionIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartLineItemImpl &&
            (identical(other.lineId, lineId) || other.lineId == lineId) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            const DeepCollectionEquality()
                .equals(other._selectedOptionIds, _selectedOptionIds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lineId, product, quantity,
      const DeepCollectionEquality().hash(_selectedOptionIds));

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CartLineItemImplCopyWith<_$CartLineItemImpl> get copyWith =>
      __$$CartLineItemImplCopyWithImpl<_$CartLineItemImpl>(this, _$identity);
}

abstract class _CartLineItem extends CartLineItem {
  const factory _CartLineItem(
      {required final String lineId,
      required final ProductModel product,
      required final int quantity,
      final List<String> selectedOptionIds}) = _$CartLineItemImpl;
  const _CartLineItem._() : super._();

  @override
  String get lineId;
  @override
  ProductModel get product;
  @override
  int get quantity;
  @override
  List<String> get selectedOptionIds;

  /// Create a copy of CartLineItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CartLineItemImplCopyWith<_$CartLineItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
