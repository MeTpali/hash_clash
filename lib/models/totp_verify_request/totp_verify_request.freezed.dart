// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_verify_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpVerifyRequest _$TotpVerifyRequestFromJson(Map<String, dynamic> json) {
  return _TotpVerifyRequest.fromJson(json);
}

/// @nodoc
mixin _$TotpVerifyRequest {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'code')
  String get code => throw _privateConstructorUsedError;

  /// Serializes this TotpVerifyRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpVerifyRequestCopyWith<TotpVerifyRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpVerifyRequestCopyWith<$Res> {
  factory $TotpVerifyRequestCopyWith(
    TotpVerifyRequest value,
    $Res Function(TotpVerifyRequest) then,
  ) = _$TotpVerifyRequestCopyWithImpl<$Res, TotpVerifyRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'code') String code,
  });
}

/// @nodoc
class _$TotpVerifyRequestCopyWithImpl<$Res, $Val extends TotpVerifyRequest>
    implements $TotpVerifyRequestCopyWith<$Res> {
  _$TotpVerifyRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? code = null}) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TotpVerifyRequestImplCopyWith<$Res>
    implements $TotpVerifyRequestCopyWith<$Res> {
  factory _$$TotpVerifyRequestImplCopyWith(
    _$TotpVerifyRequestImpl value,
    $Res Function(_$TotpVerifyRequestImpl) then,
  ) = __$$TotpVerifyRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'code') String code,
  });
}

/// @nodoc
class __$$TotpVerifyRequestImplCopyWithImpl<$Res>
    extends _$TotpVerifyRequestCopyWithImpl<$Res, _$TotpVerifyRequestImpl>
    implements _$$TotpVerifyRequestImplCopyWith<$Res> {
  __$$TotpVerifyRequestImplCopyWithImpl(
    _$TotpVerifyRequestImpl _value,
    $Res Function(_$TotpVerifyRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? code = null}) {
    return _then(
      _$TotpVerifyRequestImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TotpVerifyRequestImpl implements _TotpVerifyRequest {
  const _$TotpVerifyRequestImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'code') required this.code,
  });

  factory _$TotpVerifyRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpVerifyRequestImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'code')
  final String code;

  @override
  String toString() {
    return 'TotpVerifyRequest(userId: $userId, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpVerifyRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, code);

  /// Create a copy of TotpVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpVerifyRequestImplCopyWith<_$TotpVerifyRequestImpl> get copyWith =>
      __$$TotpVerifyRequestImplCopyWithImpl<_$TotpVerifyRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpVerifyRequestImplToJson(this);
  }
}

abstract class _TotpVerifyRequest implements TotpVerifyRequest {
  const factory _TotpVerifyRequest({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'code') required final String code,
  }) = _$TotpVerifyRequestImpl;

  factory _TotpVerifyRequest.fromJson(Map<String, dynamic> json) =
      _$TotpVerifyRequestImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'code')
  String get code;

  /// Create a copy of TotpVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpVerifyRequestImplCopyWith<_$TotpVerifyRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
