// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_confirm_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpConfirmResponse _$TotpConfirmResponseFromJson(Map<String, dynamic> json) {
  return _TotpConfirmResponse.fromJson(json);
}

/// @nodoc
mixin _$TotpConfirmResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String get message => throw _privateConstructorUsedError;

  /// Serializes this TotpConfirmResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpConfirmResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpConfirmResponseCopyWith<TotpConfirmResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpConfirmResponseCopyWith<$Res> {
  factory $TotpConfirmResponseCopyWith(
    TotpConfirmResponse value,
    $Res Function(TotpConfirmResponse) then,
  ) = _$TotpConfirmResponseCopyWithImpl<$Res, TotpConfirmResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'message') String message,
  });
}

/// @nodoc
class _$TotpConfirmResponseCopyWithImpl<$Res, $Val extends TotpConfirmResponse>
    implements $TotpConfirmResponseCopyWith<$Res> {
  _$TotpConfirmResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpConfirmResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? message = null}) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TotpConfirmResponseImplCopyWith<$Res>
    implements $TotpConfirmResponseCopyWith<$Res> {
  factory _$$TotpConfirmResponseImplCopyWith(
    _$TotpConfirmResponseImpl value,
    $Res Function(_$TotpConfirmResponseImpl) then,
  ) = __$$TotpConfirmResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'message') String message,
  });
}

/// @nodoc
class __$$TotpConfirmResponseImplCopyWithImpl<$Res>
    extends _$TotpConfirmResponseCopyWithImpl<$Res, _$TotpConfirmResponseImpl>
    implements _$$TotpConfirmResponseImplCopyWith<$Res> {
  __$$TotpConfirmResponseImplCopyWithImpl(
    _$TotpConfirmResponseImpl _value,
    $Res Function(_$TotpConfirmResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpConfirmResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? message = null}) {
    return _then(
      _$TotpConfirmResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TotpConfirmResponseImpl implements _TotpConfirmResponse {
  const _$TotpConfirmResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'message') required this.message,
  });

  factory _$TotpConfirmResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpConfirmResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'message')
  final String message;

  @override
  String toString() {
    return 'TotpConfirmResponse(userId: $userId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpConfirmResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, message);

  /// Create a copy of TotpConfirmResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpConfirmResponseImplCopyWith<_$TotpConfirmResponseImpl> get copyWith =>
      __$$TotpConfirmResponseImplCopyWithImpl<_$TotpConfirmResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpConfirmResponseImplToJson(this);
  }
}

abstract class _TotpConfirmResponse implements TotpConfirmResponse {
  const factory _TotpConfirmResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'message') required final String message,
  }) = _$TotpConfirmResponseImpl;

  factory _TotpConfirmResponse.fromJson(Map<String, dynamic> json) =
      _$TotpConfirmResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'message')
  String get message;

  /// Create a copy of TotpConfirmResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpConfirmResponseImplCopyWith<_$TotpConfirmResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
