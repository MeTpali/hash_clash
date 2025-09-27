// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totp_confirm_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpConfirmRequest _$TotpConfirmRequestFromJson(Map<String, dynamic> json) {
  return _TotpConfirmRequest.fromJson(json);
}

/// @nodoc
mixin _$TotpConfirmRequest {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'code')
  String get code => throw _privateConstructorUsedError;

  /// Serializes this TotpConfirmRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpConfirmRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpConfirmRequestCopyWith<TotpConfirmRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpConfirmRequestCopyWith<$Res> {
  factory $TotpConfirmRequestCopyWith(
    TotpConfirmRequest value,
    $Res Function(TotpConfirmRequest) then,
  ) = _$TotpConfirmRequestCopyWithImpl<$Res, TotpConfirmRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'code') String code,
  });
}

/// @nodoc
class _$TotpConfirmRequestCopyWithImpl<$Res, $Val extends TotpConfirmRequest>
    implements $TotpConfirmRequestCopyWith<$Res> {
  _$TotpConfirmRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpConfirmRequest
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
abstract class _$$TotpConfirmRequestImplCopyWith<$Res>
    implements $TotpConfirmRequestCopyWith<$Res> {
  factory _$$TotpConfirmRequestImplCopyWith(
    _$TotpConfirmRequestImpl value,
    $Res Function(_$TotpConfirmRequestImpl) then,
  ) = __$$TotpConfirmRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'code') String code,
  });
}

/// @nodoc
class __$$TotpConfirmRequestImplCopyWithImpl<$Res>
    extends _$TotpConfirmRequestCopyWithImpl<$Res, _$TotpConfirmRequestImpl>
    implements _$$TotpConfirmRequestImplCopyWith<$Res> {
  __$$TotpConfirmRequestImplCopyWithImpl(
    _$TotpConfirmRequestImpl _value,
    $Res Function(_$TotpConfirmRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpConfirmRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? code = null}) {
    return _then(
      _$TotpConfirmRequestImpl(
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
class _$TotpConfirmRequestImpl implements _TotpConfirmRequest {
  const _$TotpConfirmRequestImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'code') required this.code,
  });

  factory _$TotpConfirmRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpConfirmRequestImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'code')
  final String code;

  @override
  String toString() {
    return 'TotpConfirmRequest(userId: $userId, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpConfirmRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, code);

  /// Create a copy of TotpConfirmRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpConfirmRequestImplCopyWith<_$TotpConfirmRequestImpl> get copyWith =>
      __$$TotpConfirmRequestImplCopyWithImpl<_$TotpConfirmRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpConfirmRequestImplToJson(this);
  }
}

abstract class _TotpConfirmRequest implements TotpConfirmRequest {
  const factory _TotpConfirmRequest({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'code') required final String code,
  }) = _$TotpConfirmRequestImpl;

  factory _TotpConfirmRequest.fromJson(Map<String, dynamic> json) =
      _$TotpConfirmRequestImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'code')
  String get code;

  /// Create a copy of TotpConfirmRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpConfirmRequestImplCopyWith<_$TotpConfirmRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
