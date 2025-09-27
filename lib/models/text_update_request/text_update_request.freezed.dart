// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_update_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextUpdateRequest _$TextUpdateRequestFromJson(Map<String, dynamic> json) {
  return _TextUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$TextUpdateRequest {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'encryption_type')
  EncryptionType? get encryptionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'text')
  String? get text => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool? get isActive => throw _privateConstructorUsedError;

  /// Serializes this TextUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextUpdateRequestCopyWith<TextUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextUpdateRequestCopyWith<$Res> {
  factory $TextUpdateRequestCopyWith(
    TextUpdateRequest value,
    $Res Function(TextUpdateRequest) then,
  ) = _$TextUpdateRequestCopyWithImpl<$Res, TextUpdateRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'encryption_type') EncryptionType? encryptionType,
    @JsonKey(name: 'text') String? text,
    @JsonKey(name: 'is_active') bool? isActive,
  });
}

/// @nodoc
class _$TextUpdateRequestCopyWithImpl<$Res, $Val extends TextUpdateRequest>
    implements $TextUpdateRequestCopyWith<$Res> {
  _$TextUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? encryptionType = freezed,
    Object? text = freezed,
    Object? isActive = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            encryptionType: freezed == encryptionType
                ? _value.encryptionType
                : encryptionType // ignore: cast_nullable_to_non_nullable
                      as EncryptionType?,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: freezed == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TextUpdateRequestImplCopyWith<$Res>
    implements $TextUpdateRequestCopyWith<$Res> {
  factory _$$TextUpdateRequestImplCopyWith(
    _$TextUpdateRequestImpl value,
    $Res Function(_$TextUpdateRequestImpl) then,
  ) = __$$TextUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'encryption_type') EncryptionType? encryptionType,
    @JsonKey(name: 'text') String? text,
    @JsonKey(name: 'is_active') bool? isActive,
  });
}

/// @nodoc
class __$$TextUpdateRequestImplCopyWithImpl<$Res>
    extends _$TextUpdateRequestCopyWithImpl<$Res, _$TextUpdateRequestImpl>
    implements _$$TextUpdateRequestImplCopyWith<$Res> {
  __$$TextUpdateRequestImplCopyWithImpl(
    _$TextUpdateRequestImpl _value,
    $Res Function(_$TextUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? encryptionType = freezed,
    Object? text = freezed,
    Object? isActive = freezed,
  }) {
    return _then(
      _$TextUpdateRequestImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        encryptionType: freezed == encryptionType
            ? _value.encryptionType
            : encryptionType // ignore: cast_nullable_to_non_nullable
                  as EncryptionType?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: freezed == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextUpdateRequestImpl implements _TextUpdateRequest {
  const _$TextUpdateRequestImpl({
    @JsonKey(name: 'id') required this.id,
    @JsonKey(name: 'encryption_type') this.encryptionType,
    @JsonKey(name: 'text') this.text,
    @JsonKey(name: 'is_active') this.isActive,
  });

  factory _$TextUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextUpdateRequestImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'encryption_type')
  final EncryptionType? encryptionType;
  @override
  @JsonKey(name: 'text')
  final String? text;
  @override
  @JsonKey(name: 'is_active')
  final bool? isActive;

  @override
  String toString() {
    return 'TextUpdateRequest(id: $id, encryptionType: $encryptionType, text: $text, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextUpdateRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.encryptionType, encryptionType) ||
                other.encryptionType == encryptionType) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, encryptionType, text, isActive);

  /// Create a copy of TextUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextUpdateRequestImplCopyWith<_$TextUpdateRequestImpl> get copyWith =>
      __$$TextUpdateRequestImplCopyWithImpl<_$TextUpdateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextUpdateRequestImplToJson(this);
  }
}

abstract class _TextUpdateRequest implements TextUpdateRequest {
  const factory _TextUpdateRequest({
    @JsonKey(name: 'id') required final int id,
    @JsonKey(name: 'encryption_type') final EncryptionType? encryptionType,
    @JsonKey(name: 'text') final String? text,
    @JsonKey(name: 'is_active') final bool? isActive,
  }) = _$TextUpdateRequestImpl;

  factory _TextUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$TextUpdateRequestImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'encryption_type')
  EncryptionType? get encryptionType;
  @override
  @JsonKey(name: 'text')
  String? get text;
  @override
  @JsonKey(name: 'is_active')
  bool? get isActive;

  /// Create a copy of TextUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextUpdateRequestImplCopyWith<_$TextUpdateRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
