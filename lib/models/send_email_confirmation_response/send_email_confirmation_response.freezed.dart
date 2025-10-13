// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_email_confirmation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SendEmailConfirmationResponse _$SendEmailConfirmationResponseFromJson(
  Map<String, dynamic> json,
) {
  return _SendEmailConfirmationResponse.fromJson(json);
}

/// @nodoc
mixin _$SendEmailConfirmationResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this SendEmailConfirmationResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendEmailConfirmationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendEmailConfirmationResponseCopyWith<SendEmailConfirmationResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendEmailConfirmationResponseCopyWith<$Res> {
  factory $SendEmailConfirmationResponseCopyWith(
    SendEmailConfirmationResponse value,
    $Res Function(SendEmailConfirmationResponse) then,
  ) =
      _$SendEmailConfirmationResponseCopyWithImpl<
        $Res,
        SendEmailConfirmationResponse
      >;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$SendEmailConfirmationResponseCopyWithImpl<
  $Res,
  $Val extends SendEmailConfirmationResponse
>
    implements $SendEmailConfirmationResponseCopyWith<$Res> {
  _$SendEmailConfirmationResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendEmailConfirmationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? message = freezed}) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$SendEmailConfirmationResponseImplCopyWith<$Res>
    implements $SendEmailConfirmationResponseCopyWith<$Res> {
  factory _$$SendEmailConfirmationResponseImplCopyWith(
    _$SendEmailConfirmationResponseImpl value,
    $Res Function(_$SendEmailConfirmationResponseImpl) then,
  ) = __$$SendEmailConfirmationResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$SendEmailConfirmationResponseImplCopyWithImpl<$Res>
    extends
        _$SendEmailConfirmationResponseCopyWithImpl<
          $Res,
          _$SendEmailConfirmationResponseImpl
        >
    implements _$$SendEmailConfirmationResponseImplCopyWith<$Res> {
  __$$SendEmailConfirmationResponseImplCopyWithImpl(
    _$SendEmailConfirmationResponseImpl _value,
    $Res Function(_$SendEmailConfirmationResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SendEmailConfirmationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? message = freezed}) {
    return _then(
      _$SendEmailConfirmationResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$SendEmailConfirmationResponseImpl
    implements _SendEmailConfirmationResponse {
  const _$SendEmailConfirmationResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'message') this.message,
  });

  factory _$SendEmailConfirmationResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SendEmailConfirmationResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'SendEmailConfirmationResponse(userId: $userId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendEmailConfirmationResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, message);

  /// Create a copy of SendEmailConfirmationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendEmailConfirmationResponseImplCopyWith<
    _$SendEmailConfirmationResponseImpl
  >
  get copyWith =>
      __$$SendEmailConfirmationResponseImplCopyWithImpl<
        _$SendEmailConfirmationResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendEmailConfirmationResponseImplToJson(this);
  }
}

abstract class _SendEmailConfirmationResponse
    implements SendEmailConfirmationResponse {
  const factory _SendEmailConfirmationResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'message') final String? message,
  }) = _$SendEmailConfirmationResponseImpl;

  factory _SendEmailConfirmationResponse.fromJson(Map<String, dynamic> json) =
      _$SendEmailConfirmationResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of SendEmailConfirmationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendEmailConfirmationResponseImplCopyWith<
    _$SendEmailConfirmationResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
