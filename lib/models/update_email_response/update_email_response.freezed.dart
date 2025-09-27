// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_email_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UpdateEmailResponse _$UpdateEmailResponseFromJson(Map<String, dynamic> json) {
  return _UpdateEmailResponse.fromJson(json);
}

/// @nodoc
mixin _$UpdateEmailResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this UpdateEmailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateEmailResponseCopyWith<UpdateEmailResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateEmailResponseCopyWith<$Res> {
  factory $UpdateEmailResponseCopyWith(
    UpdateEmailResponse value,
    $Res Function(UpdateEmailResponse) then,
  ) = _$UpdateEmailResponseCopyWithImpl<$Res, UpdateEmailResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$UpdateEmailResponseCopyWithImpl<$Res, $Val extends UpdateEmailResponse>
    implements $UpdateEmailResponseCopyWith<$Res> {
  _$UpdateEmailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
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
abstract class _$$UpdateEmailResponseImplCopyWith<$Res>
    implements $UpdateEmailResponseCopyWith<$Res> {
  factory _$$UpdateEmailResponseImplCopyWith(
    _$UpdateEmailResponseImpl value,
    $Res Function(_$UpdateEmailResponseImpl) then,
  ) = __$$UpdateEmailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$UpdateEmailResponseImplCopyWithImpl<$Res>
    extends _$UpdateEmailResponseCopyWithImpl<$Res, _$UpdateEmailResponseImpl>
    implements _$$UpdateEmailResponseImplCopyWith<$Res> {
  __$$UpdateEmailResponseImplCopyWithImpl(
    _$UpdateEmailResponseImpl _value,
    $Res Function(_$UpdateEmailResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? message = freezed,
  }) {
    return _then(
      _$UpdateEmailResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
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
class _$UpdateEmailResponseImpl implements _UpdateEmailResponse {
  const _$UpdateEmailResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'email') required this.email,
    @JsonKey(name: 'message') this.message,
  });

  factory _$UpdateEmailResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateEmailResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'email')
  final String email;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'UpdateEmailResponse(userId: $userId, email: $email, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateEmailResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, email, message);

  /// Create a copy of UpdateEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateEmailResponseImplCopyWith<_$UpdateEmailResponseImpl> get copyWith =>
      __$$UpdateEmailResponseImplCopyWithImpl<_$UpdateEmailResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateEmailResponseImplToJson(this);
  }
}

abstract class _UpdateEmailResponse implements UpdateEmailResponse {
  const factory _UpdateEmailResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'email') required final String email,
    @JsonKey(name: 'message') final String? message,
  }) = _$UpdateEmailResponseImpl;

  factory _UpdateEmailResponse.fromJson(Map<String, dynamic> json) =
      _$UpdateEmailResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'email')
  String get email;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of UpdateEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateEmailResponseImplCopyWith<_$UpdateEmailResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
