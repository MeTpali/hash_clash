// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_create_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextCreateResponse _$TextCreateResponseFromJson(Map<String, dynamic> json) {
  return _TextCreateResponse.fromJson(json);
}

/// @nodoc
mixin _$TextCreateResponse {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_type')
  EncryptionType get encryptionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this TextCreateResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextCreateResponseCopyWith<TextCreateResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextCreateResponseCopyWith<$Res> {
  factory $TextCreateResponseCopyWith(
    TextCreateResponse value,
    $Res Function(TextCreateResponse) then,
  ) = _$TextCreateResponseCopyWithImpl<$Res, TextCreateResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$TextCreateResponseCopyWithImpl<$Res, $Val extends TextCreateResponse>
    implements $TextCreateResponseCopyWith<$Res> {
  _$TextCreateResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? encryptionType = null,
    Object? createdAt = null,
    Object? message = freezed,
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
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TextCreateResponseImplCopyWith<$Res>
    implements $TextCreateResponseCopyWith<$Res> {
  factory _$$TextCreateResponseImplCopyWith(
    _$TextCreateResponseImpl value,
    $Res Function(_$TextCreateResponseImpl) then,
  ) = __$$TextCreateResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$TextCreateResponseImplCopyWithImpl<$Res>
    extends _$TextCreateResponseCopyWithImpl<$Res, _$TextCreateResponseImpl>
    implements _$$TextCreateResponseImplCopyWith<$Res> {
  __$$TextCreateResponseImplCopyWithImpl(
    _$TextCreateResponseImpl _value,
    $Res Function(_$TextCreateResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? encryptionType = null,
    Object? createdAt = null,
    Object? message = freezed,
  }) {
    return _then(
      _$TextCreateResponseImpl(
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
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextCreateResponseImpl implements _TextCreateResponse {
  const _$TextCreateResponseImpl({
    @JsonKey(name: 'id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'encryption_type') required this.encryptionType,
    @JsonKey(name: 'created_at') required this.createdAt,
    @JsonKey(name: 'message') this.message,
  });

  factory _$TextCreateResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextCreateResponseImplFromJson(json);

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
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'TextCreateResponse(id: $id, userId: $userId, encryptionType: $encryptionType, createdAt: $createdAt, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextCreateResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.encryptionType, encryptionType) ||
                other.encryptionType == encryptionType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userId, encryptionType, createdAt, message);

  /// Create a copy of TextCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextCreateResponseImplCopyWith<_$TextCreateResponseImpl> get copyWith =>
      __$$TextCreateResponseImplCopyWithImpl<_$TextCreateResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextCreateResponseImplToJson(this);
  }
}

abstract class _TextCreateResponse implements TextCreateResponse {
  const factory _TextCreateResponse({
    @JsonKey(name: 'id') required final int id,
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'encryption_type')
    required final EncryptionType encryptionType,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
    @JsonKey(name: 'message') final String? message,
  }) = _$TextCreateResponseImpl;

  factory _TextCreateResponse.fromJson(Map<String, dynamic> json) =
      _$TextCreateResponseImpl.fromJson;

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
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of TextCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextCreateResponseImplCopyWith<_$TextCreateResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
