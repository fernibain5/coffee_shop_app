// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CategoryModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryModelCopyWith<CategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryModelCopyWith<$Res> {
  factory $CategoryModelCopyWith(
          CategoryModel value, $Res Function(CategoryModel) then) =
      _$CategoryModelCopyWithImpl<$Res, CategoryModel>;
  @useResult
  $Res call({String id, String name, int sortOrder, bool isActive});
}

/// @nodoc
class _$CategoryModelCopyWithImpl<$Res, $Val extends CategoryModel>
    implements $CategoryModelCopyWith<$Res> {
  _$CategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sortOrder = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryModelImplCopyWith<$Res>
    implements $CategoryModelCopyWith<$Res> {
  factory _$$CategoryModelImplCopyWith(
          _$CategoryModelImpl value, $Res Function(_$CategoryModelImpl) then) =
      __$$CategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, int sortOrder, bool isActive});
}

/// @nodoc
class __$$CategoryModelImplCopyWithImpl<$Res>
    extends _$CategoryModelCopyWithImpl<$Res, _$CategoryModelImpl>
    implements _$$CategoryModelImplCopyWith<$Res> {
  __$$CategoryModelImplCopyWithImpl(
      _$CategoryModelImpl _value, $Res Function(_$CategoryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sortOrder = null,
    Object? isActive = null,
  }) {
    return _then(_$CategoryModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CategoryModelImpl implements _CategoryModel {
  const _$CategoryModelImpl(
      {required this.id,
      required this.name,
      required this.sortOrder,
      required this.isActive});

  @override
  final String id;
  @override
  final String name;
  @override
  final int sortOrder;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'CategoryModel(id: $id, name: $name, sortOrder: $sortOrder, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, sortOrder, isActive);

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryModelImplCopyWith<_$CategoryModelImpl> get copyWith =>
      __$$CategoryModelImplCopyWithImpl<_$CategoryModelImpl>(this, _$identity);
}

abstract class _CategoryModel implements CategoryModel {
  const factory _CategoryModel(
      {required final String id,
      required final String name,
      required final int sortOrder,
      required final bool isActive}) = _$CategoryModelImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  int get sortOrder;
  @override
  bool get isActive;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryModelImplCopyWith<_$CategoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ModifierOptionModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get priceDelta => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Create a copy of ModifierOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModifierOptionModelCopyWith<ModifierOptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModifierOptionModelCopyWith<$Res> {
  factory $ModifierOptionModelCopyWith(
          ModifierOptionModel value, $Res Function(ModifierOptionModel) then) =
      _$ModifierOptionModelCopyWithImpl<$Res, ModifierOptionModel>;
  @useResult
  $Res call(
      {String id, String name, int priceDelta, int sortOrder, bool isActive});
}

/// @nodoc
class _$ModifierOptionModelCopyWithImpl<$Res, $Val extends ModifierOptionModel>
    implements $ModifierOptionModelCopyWith<$Res> {
  _$ModifierOptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModifierOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceDelta = null,
    Object? sortOrder = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      priceDelta: null == priceDelta
          ? _value.priceDelta
          : priceDelta // ignore: cast_nullable_to_non_nullable
              as int,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ModifierOptionModelImplCopyWith<$Res>
    implements $ModifierOptionModelCopyWith<$Res> {
  factory _$$ModifierOptionModelImplCopyWith(_$ModifierOptionModelImpl value,
          $Res Function(_$ModifierOptionModelImpl) then) =
      __$$ModifierOptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String name, int priceDelta, int sortOrder, bool isActive});
}

/// @nodoc
class __$$ModifierOptionModelImplCopyWithImpl<$Res>
    extends _$ModifierOptionModelCopyWithImpl<$Res, _$ModifierOptionModelImpl>
    implements _$$ModifierOptionModelImplCopyWith<$Res> {
  __$$ModifierOptionModelImplCopyWithImpl(_$ModifierOptionModelImpl _value,
      $Res Function(_$ModifierOptionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModifierOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceDelta = null,
    Object? sortOrder = null,
    Object? isActive = null,
  }) {
    return _then(_$ModifierOptionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      priceDelta: null == priceDelta
          ? _value.priceDelta
          : priceDelta // ignore: cast_nullable_to_non_nullable
              as int,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ModifierOptionModelImpl implements _ModifierOptionModel {
  const _$ModifierOptionModelImpl(
      {required this.id,
      required this.name,
      required this.priceDelta,
      required this.sortOrder,
      required this.isActive});

  @override
  final String id;
  @override
  final String name;
  @override
  final int priceDelta;
  @override
  final int sortOrder;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'ModifierOptionModel(id: $id, name: $name, priceDelta: $priceDelta, sortOrder: $sortOrder, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModifierOptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.priceDelta, priceDelta) ||
                other.priceDelta == priceDelta) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, priceDelta, sortOrder, isActive);

  /// Create a copy of ModifierOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModifierOptionModelImplCopyWith<_$ModifierOptionModelImpl> get copyWith =>
      __$$ModifierOptionModelImplCopyWithImpl<_$ModifierOptionModelImpl>(
          this, _$identity);
}

abstract class _ModifierOptionModel implements ModifierOptionModel {
  const factory _ModifierOptionModel(
      {required final String id,
      required final String name,
      required final int priceDelta,
      required final int sortOrder,
      required final bool isActive}) = _$ModifierOptionModelImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  int get priceDelta;
  @override
  int get sortOrder;
  @override
  bool get isActive;

  /// Create a copy of ModifierOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModifierOptionModelImplCopyWith<_$ModifierOptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ModifierGroupModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get minSelect => throw _privateConstructorUsedError;
  int? get maxSelect => throw _privateConstructorUsedError;
  bool get allowQuantity => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  List<ModifierOptionModel> get options => throw _privateConstructorUsedError;

  /// Create a copy of ModifierGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModifierGroupModelCopyWith<ModifierGroupModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModifierGroupModelCopyWith<$Res> {
  factory $ModifierGroupModelCopyWith(
          ModifierGroupModel value, $Res Function(ModifierGroupModel) then) =
      _$ModifierGroupModelCopyWithImpl<$Res, ModifierGroupModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      int minSelect,
      int? maxSelect,
      bool allowQuantity,
      int sortOrder,
      List<ModifierOptionModel> options});
}

/// @nodoc
class _$ModifierGroupModelCopyWithImpl<$Res, $Val extends ModifierGroupModel>
    implements $ModifierGroupModelCopyWith<$Res> {
  _$ModifierGroupModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModifierGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? minSelect = null,
    Object? maxSelect = freezed,
    Object? allowQuantity = null,
    Object? sortOrder = null,
    Object? options = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      minSelect: null == minSelect
          ? _value.minSelect
          : minSelect // ignore: cast_nullable_to_non_nullable
              as int,
      maxSelect: freezed == maxSelect
          ? _value.maxSelect
          : maxSelect // ignore: cast_nullable_to_non_nullable
              as int?,
      allowQuantity: null == allowQuantity
          ? _value.allowQuantity
          : allowQuantity // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<ModifierOptionModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ModifierGroupModelImplCopyWith<$Res>
    implements $ModifierGroupModelCopyWith<$Res> {
  factory _$$ModifierGroupModelImplCopyWith(_$ModifierGroupModelImpl value,
          $Res Function(_$ModifierGroupModelImpl) then) =
      __$$ModifierGroupModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      int minSelect,
      int? maxSelect,
      bool allowQuantity,
      int sortOrder,
      List<ModifierOptionModel> options});
}

/// @nodoc
class __$$ModifierGroupModelImplCopyWithImpl<$Res>
    extends _$ModifierGroupModelCopyWithImpl<$Res, _$ModifierGroupModelImpl>
    implements _$$ModifierGroupModelImplCopyWith<$Res> {
  __$$ModifierGroupModelImplCopyWithImpl(_$ModifierGroupModelImpl _value,
      $Res Function(_$ModifierGroupModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModifierGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? minSelect = null,
    Object? maxSelect = freezed,
    Object? allowQuantity = null,
    Object? sortOrder = null,
    Object? options = null,
  }) {
    return _then(_$ModifierGroupModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      minSelect: null == minSelect
          ? _value.minSelect
          : minSelect // ignore: cast_nullable_to_non_nullable
              as int,
      maxSelect: freezed == maxSelect
          ? _value.maxSelect
          : maxSelect // ignore: cast_nullable_to_non_nullable
              as int?,
      allowQuantity: null == allowQuantity
          ? _value.allowQuantity
          : allowQuantity // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<ModifierOptionModel>,
    ));
  }
}

/// @nodoc

class _$ModifierGroupModelImpl implements _ModifierGroupModel {
  const _$ModifierGroupModelImpl(
      {required this.id,
      required this.name,
      required this.minSelect,
      this.maxSelect,
      required this.allowQuantity,
      required this.sortOrder,
      required final List<ModifierOptionModel> options})
      : _options = options;

  @override
  final String id;
  @override
  final String name;
  @override
  final int minSelect;
  @override
  final int? maxSelect;
  @override
  final bool allowQuantity;
  @override
  final int sortOrder;
  final List<ModifierOptionModel> _options;
  @override
  List<ModifierOptionModel> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  String toString() {
    return 'ModifierGroupModel(id: $id, name: $name, minSelect: $minSelect, maxSelect: $maxSelect, allowQuantity: $allowQuantity, sortOrder: $sortOrder, options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModifierGroupModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.minSelect, minSelect) ||
                other.minSelect == minSelect) &&
            (identical(other.maxSelect, maxSelect) ||
                other.maxSelect == maxSelect) &&
            (identical(other.allowQuantity, allowQuantity) ||
                other.allowQuantity == allowQuantity) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other._options, _options));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, minSelect, maxSelect,
      allowQuantity, sortOrder, const DeepCollectionEquality().hash(_options));

  /// Create a copy of ModifierGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModifierGroupModelImplCopyWith<_$ModifierGroupModelImpl> get copyWith =>
      __$$ModifierGroupModelImplCopyWithImpl<_$ModifierGroupModelImpl>(
          this, _$identity);
}

abstract class _ModifierGroupModel implements ModifierGroupModel {
  const factory _ModifierGroupModel(
          {required final String id,
          required final String name,
          required final int minSelect,
          final int? maxSelect,
          required final bool allowQuantity,
          required final int sortOrder,
          required final List<ModifierOptionModel> options}) =
      _$ModifierGroupModelImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  int get minSelect;
  @override
  int? get maxSelect;
  @override
  bool get allowQuantity;
  @override
  int get sortOrder;
  @override
  List<ModifierOptionModel> get options;

  /// Create a copy of ModifierGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModifierGroupModelImplCopyWith<_$ModifierGroupModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ProductModel {
  String get id => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get basePrice => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  List<ModifierGroupModel> get modifierGroups =>
      throw _privateConstructorUsedError;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductModelCopyWith<ProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelCopyWith<$Res> {
  factory $ProductModelCopyWith(
          ProductModel value, $Res Function(ProductModel) then) =
      _$ProductModelCopyWithImpl<$Res, ProductModel>;
  @useResult
  $Res call(
      {String id,
      String? categoryId,
      String name,
      String? description,
      int basePrice,
      bool isActive,
      List<ModifierGroupModel> modifierGroups});
}

/// @nodoc
class _$ProductModelCopyWithImpl<$Res, $Val extends ProductModel>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? basePrice = null,
    Object? isActive = null,
    Object? modifierGroups = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      basePrice: null == basePrice
          ? _value.basePrice
          : basePrice // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      modifierGroups: null == modifierGroups
          ? _value.modifierGroups
          : modifierGroups // ignore: cast_nullable_to_non_nullable
              as List<ModifierGroupModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductModelImplCopyWith<$Res>
    implements $ProductModelCopyWith<$Res> {
  factory _$$ProductModelImplCopyWith(
          _$ProductModelImpl value, $Res Function(_$ProductModelImpl) then) =
      __$$ProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? categoryId,
      String name,
      String? description,
      int basePrice,
      bool isActive,
      List<ModifierGroupModel> modifierGroups});
}

/// @nodoc
class __$$ProductModelImplCopyWithImpl<$Res>
    extends _$ProductModelCopyWithImpl<$Res, _$ProductModelImpl>
    implements _$$ProductModelImplCopyWith<$Res> {
  __$$ProductModelImplCopyWithImpl(
      _$ProductModelImpl _value, $Res Function(_$ProductModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? basePrice = null,
    Object? isActive = null,
    Object? modifierGroups = null,
  }) {
    return _then(_$ProductModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      basePrice: null == basePrice
          ? _value.basePrice
          : basePrice // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      modifierGroups: null == modifierGroups
          ? _value._modifierGroups
          : modifierGroups // ignore: cast_nullable_to_non_nullable
              as List<ModifierGroupModel>,
    ));
  }
}

/// @nodoc

class _$ProductModelImpl implements _ProductModel {
  const _$ProductModelImpl(
      {required this.id,
      this.categoryId,
      required this.name,
      this.description,
      required this.basePrice,
      required this.isActive,
      final List<ModifierGroupModel> modifierGroups = const []})
      : _modifierGroups = modifierGroups;

  @override
  final String id;
  @override
  final String? categoryId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int basePrice;
  @override
  final bool isActive;
  final List<ModifierGroupModel> _modifierGroups;
  @override
  @JsonKey()
  List<ModifierGroupModel> get modifierGroups {
    if (_modifierGroups is EqualUnmodifiableListView) return _modifierGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modifierGroups);
  }

  @override
  String toString() {
    return 'ProductModel(id: $id, categoryId: $categoryId, name: $name, description: $description, basePrice: $basePrice, isActive: $isActive, modifierGroups: $modifierGroups)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            const DeepCollectionEquality()
                .equals(other._modifierGroups, _modifierGroups));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      categoryId,
      name,
      description,
      basePrice,
      isActive,
      const DeepCollectionEquality().hash(_modifierGroups));

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      __$$ProductModelImplCopyWithImpl<_$ProductModelImpl>(this, _$identity);
}

abstract class _ProductModel implements ProductModel {
  const factory _ProductModel(
      {required final String id,
      final String? categoryId,
      required final String name,
      final String? description,
      required final int basePrice,
      required final bool isActive,
      final List<ModifierGroupModel> modifierGroups}) = _$ProductModelImpl;

  @override
  String get id;
  @override
  String? get categoryId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get basePrice;
  @override
  bool get isActive;
  @override
  List<ModifierGroupModel> get modifierGroups;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
