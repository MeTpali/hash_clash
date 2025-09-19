// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_generate_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpGenerateResponse _$TotpGenerateResponseFromJson(Map<String, dynamic> json) {
  return _TotpGenerateResponse.fromJson(json);
}

/// @nodoc
mixin _$TotpGenerateResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'totp_uri')
  String get totpUri => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this TotpGenerateResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpGenerateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpGenerateResponseCopyWith<TotpGenerateResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpGenerateResponseCopyWith<$Res> {
  factory $TotpGenerateResponseCopyWith(
    TotpGenerateResponse value,
    $Res Function(TotpGenerateResponse) then,
  ) = _$TotpGenerateResponseCopyWithImpl<$Res, TotpGenerateResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'totp_uri') String totpUri,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$TotpGenerateResponseCopyWithImpl<
  $Res,
  $Val extends TotpGenerateResponse
>
    implements $TotpGenerateResponseCopyWith<$Res> {
  _$TotpGenerateResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpGenerateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? totpUri = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            totpUri: null == totpUri
                ? _value.totpUri
                : totpUri // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$TotpGenerateResponseImplCopyWith<$Res>
    implements $TotpGenerateResponseCopyWith<$Res> {
  factory _$$TotpGenerateResponseImplCopyWith(
    _$TotpGenerateResponseImpl value,
    $Res Function(_$TotpGenerateResponseImpl) then,
  ) = __$$TotpGenerateResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'totp_uri') String totpUri,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$TotpGenerateResponseImplCopyWithImpl<$Res>
    extends _$TotpGenerateResponseCopyWithImpl<$Res, _$TotpGenerateResponseImpl>
    implements _$$TotpGenerateResponseImplCopyWith<$Res> {
  __$$TotpGenerateResponseImplCopyWithImpl(
    _$TotpGenerateResponseImpl _value,
    $Res Function(_$TotpGenerateResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpGenerateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? totpUri = null,
    Object? message = freezed,
  }) {
    return _then(
      _$TotpGenerateResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        totpUri: null == totpUri
            ? _value.totpUri
            : totpUri // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$TotpGenerateResponseImpl implements _TotpGenerateResponse {
  const _$TotpGenerateResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'totp_uri') required this.totpUri,
    @JsonKey(name: 'message') this.message,
  });

  factory _$TotpGenerateResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpGenerateResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'totp_uri')
  final String totpUri;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'TotpGenerateResponse(userId: $userId, totpUri: $totpUri, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpGenerateResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.totpUri, totpUri) || other.totpUri == totpUri) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, totpUri, message);

  /// Create a copy of TotpGenerateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpGenerateResponseImplCopyWith<_$TotpGenerateResponseImpl>
  get copyWith =>
      __$$TotpGenerateResponseImplCopyWithImpl<_$TotpGenerateResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpGenerateResponseImplToJson(this);
  }
}

abstract class _TotpGenerateResponse implements TotpGenerateResponse {
  const factory _TotpGenerateResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'totp_uri') required final String totpUri,
    @JsonKey(name: 'message') final String? message,
  }) = _$TotpGenerateResponseImpl;

  factory _TotpGenerateResponse.fromJson(Map<String, dynamic> json) =
      _$TotpGenerateResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'totp_uri')
  String get totpUri;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of TotpGenerateResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpGenerateResponseImplCopyWith<_$TotpGenerateResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
