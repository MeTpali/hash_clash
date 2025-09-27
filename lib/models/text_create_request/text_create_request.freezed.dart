// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextCreateRequest _$TextCreateRequestFromJson(Map<String, dynamic> json) {
  return _TextCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$TextCreateRequest {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_type')
  EncryptionType get encryptionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'text')
  String get text => throw _privateConstructorUsedError;

  /// Serializes this TextCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextCreateRequestCopyWith<TextCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextCreateRequestCopyWith<$Res> {
  factory $TextCreateRequestCopyWith(
    TextCreateRequest value,
    $Res Function(TextCreateRequest) then,
  ) = _$TextCreateRequestCopyWithImpl<$Res, TextCreateRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'text') String text,
  });
}

/// @nodoc
class _$TextCreateRequestCopyWithImpl<$Res, $Val extends TextCreateRequest>
    implements $TextCreateRequestCopyWith<$Res> {
  _$TextCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? encryptionType = null,
    Object? text = null,
  }) {
    return _then(
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TextCreateRequestImplCopyWith<$Res>
    implements $TextCreateRequestCopyWith<$Res> {
  factory _$$TextCreateRequestImplCopyWith(
    _$TextCreateRequestImpl value,
    $Res Function(_$TextCreateRequestImpl) then,
  ) = __$$TextCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'encryption_type') EncryptionType encryptionType,
    @JsonKey(name: 'text') String text,
  });
}

/// @nodoc
class __$$TextCreateRequestImplCopyWithImpl<$Res>
    extends _$TextCreateRequestCopyWithImpl<$Res, _$TextCreateRequestImpl>
    implements _$$TextCreateRequestImplCopyWith<$Res> {
  __$$TextCreateRequestImplCopyWithImpl(
    _$TextCreateRequestImpl _value,
    $Res Function(_$TextCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? encryptionType = null,
    Object? text = null,
  }) {
    return _then(
      _$TextCreateRequestImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextCreateRequestImpl implements _TextCreateRequest {
  const _$TextCreateRequestImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'encryption_type') required this.encryptionType,
    @JsonKey(name: 'text') required this.text,
  });

  factory _$TextCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextCreateRequestImplFromJson(json);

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
  String toString() {
    return 'TextCreateRequest(userId: $userId, encryptionType: $encryptionType, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextCreateRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.encryptionType, encryptionType) ||
                other.encryptionType == encryptionType) &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, encryptionType, text);

  /// Create a copy of TextCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextCreateRequestImplCopyWith<_$TextCreateRequestImpl> get copyWith =>
      __$$TextCreateRequestImplCopyWithImpl<_$TextCreateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextCreateRequestImplToJson(this);
  }
}

abstract class _TextCreateRequest implements TextCreateRequest {
  const factory _TextCreateRequest({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'encryption_type')
    required final EncryptionType encryptionType,
    @JsonKey(name: 'text') required final String text,
  }) = _$TextCreateRequestImpl;

  factory _TextCreateRequest.fromJson(Map<String, dynamic> json) =
      _$TextCreateRequestImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'encryption_type')
  EncryptionType get encryptionType;
  @override
  @JsonKey(name: 'text')
  String get text;

  /// Create a copy of TextCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextCreateRequestImplCopyWith<_$TextCreateRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
