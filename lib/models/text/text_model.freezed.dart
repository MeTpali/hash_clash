// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextModel _$TextModelFromJson(Map<String, dynamic> json) {
  return _TextModel.fromJson(json);
}

/// @nodoc
mixin _$TextModel {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_type')
  EncryptionType get encryptionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'text')
  String get text => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this TextModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextModelCopyWith<TextModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextModelCopyWith<$Res> {
  factory $TextModelCopyWith(TextModel value, $Res Function(TextModel) then) =
      _$TextModelCopyWithImpl<$Res, TextModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'text') String text,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class _$TextModelCopyWithImpl<$Res, $Val extends TextModel>
    implements $TextModelCopyWith<$Res> {
  _$TextModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? encryptionType = null,
    Object? text = null,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            encryptionType: null == encryptionType
                ? _value.encryptionType
                : encryptionType // ignore: cast_nullable_to_non_nullable
                      as EncryptionType,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TextModelImplCopyWith<$Res>
    implements $TextModelCopyWith<$Res> {
  factory _$$TextModelImplCopyWith(
    _$TextModelImpl value,
    $Res Function(_$TextModelImpl) then,
  ) = __$$TextModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'text') String text,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class __$$TextModelImplCopyWithImpl<$Res>
    extends _$TextModelCopyWithImpl<$Res, _$TextModelImpl>
    implements _$$TextModelImplCopyWith<$Res> {
  __$$TextModelImplCopyWithImpl(
    _$TextModelImpl _value,
    $Res Function(_$TextModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? encryptionType = null,
    Object? text = null,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$TextModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        encryptionType: null == encryptionType
            ? _value.encryptionType
            : encryptionType // ignore: cast_nullable_to_non_nullable
                  as EncryptionType,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextModelImpl implements _TextModel {
  const _$TextModelImpl({
    @JsonKey(name: 'id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'encryption_type') required this.encryptionType,
    @JsonKey(name: 'text') required this.text,
    @JsonKey(name: 'is_active') this.isActive = true,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$TextModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'encryption_type')
  final EncryptionType encryptionType;
  @override
  @JsonKey(name: 'text')
  final String text;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'TextModel(id: $id, userId: $userId, encryptionType: $encryptionType, text: $text, isActive: $isActive, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.encryptionType, encryptionType) ||
                other.encryptionType == encryptionType) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    encryptionType,
    text,
    isActive,
    createdAt,
  );

  /// Create a copy of TextModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextModelImplCopyWith<_$TextModelImpl> get copyWith =>
      __$$TextModelImplCopyWithImpl<_$TextModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TextModelImplToJson(this);
  }
}

abstract class _TextModel implements TextModel {
  const factory _TextModel({
    @JsonKey(name: 'id') required final int id,
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'encryption_type')
    required final EncryptionType encryptionType,
    @JsonKey(name: 'text') required final String text,
    @JsonKey(name: 'is_active') final bool isActive,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$TextModelImpl;

  factory _TextModel.fromJson(Map<String, dynamic> json) =
      _$TextModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'encryption_type')
  EncryptionType get encryptionType;
  @override
  @JsonKey(name: 'text')
  String get text;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of TextModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextModelImplCopyWith<_$TextModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
