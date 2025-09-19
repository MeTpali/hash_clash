// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_verify_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpVerifyResponse _$TotpVerifyResponseFromJson(Map<String, dynamic> json) {
  return _TotpVerifyResponse.fromJson(json);
}

/// @nodoc
mixin _$TotpVerifyResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'verified')
  bool get verified => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this TotpVerifyResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpVerifyResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpVerifyResponseCopyWith<TotpVerifyResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpVerifyResponseCopyWith<$Res> {
  factory $TotpVerifyResponseCopyWith(
    TotpVerifyResponse value,
    $Res Function(TotpVerifyResponse) then,
  ) = _$TotpVerifyResponseCopyWithImpl<$Res, TotpVerifyResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'verified') bool verified,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$TotpVerifyResponseCopyWithImpl<$Res, $Val extends TotpVerifyResponse>
    implements $TotpVerifyResponseCopyWith<$Res> {
  _$TotpVerifyResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpVerifyResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? verified = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            verified: null == verified
                ? _value.verified
                : verified // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$TotpVerifyResponseImplCopyWith<$Res>
    implements $TotpVerifyResponseCopyWith<$Res> {
  factory _$$TotpVerifyResponseImplCopyWith(
    _$TotpVerifyResponseImpl value,
    $Res Function(_$TotpVerifyResponseImpl) then,
  ) = __$$TotpVerifyResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'verified') bool verified,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$TotpVerifyResponseImplCopyWithImpl<$Res>
    extends _$TotpVerifyResponseCopyWithImpl<$Res, _$TotpVerifyResponseImpl>
    implements _$$TotpVerifyResponseImplCopyWith<$Res> {
  __$$TotpVerifyResponseImplCopyWithImpl(
    _$TotpVerifyResponseImpl _value,
    $Res Function(_$TotpVerifyResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpVerifyResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? verified = null,
    Object? message = freezed,
  }) {
    return _then(
      _$TotpVerifyResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        verified: null == verified
            ? _value.verified
            : verified // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$TotpVerifyResponseImpl implements _TotpVerifyResponse {
  const _$TotpVerifyResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'verified') required this.verified,
    @JsonKey(name: 'message') this.message,
  });

  factory _$TotpVerifyResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpVerifyResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'verified')
  final bool verified;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'TotpVerifyResponse(userId: $userId, verified: $verified, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpVerifyResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.verified, verified) ||
                other.verified == verified) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, verified, message);

  /// Create a copy of TotpVerifyResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpVerifyResponseImplCopyWith<_$TotpVerifyResponseImpl> get copyWith =>
      __$$TotpVerifyResponseImplCopyWithImpl<_$TotpVerifyResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpVerifyResponseImplToJson(this);
  }
}

abstract class _TotpVerifyResponse implements TotpVerifyResponse {
  const factory _TotpVerifyResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'verified') required final bool verified,
    @JsonKey(name: 'message') final String? message,
  }) = _$TotpVerifyResponseImpl;

  factory _TotpVerifyResponse.fromJson(Map<String, dynamic> json) =
      _$TotpVerifyResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'verified')
  bool get verified;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of TotpVerifyResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpVerifyResponseImplCopyWith<_$TotpVerifyResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
