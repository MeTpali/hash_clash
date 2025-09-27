// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_email_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AddEmailResponse _$AddEmailResponseFromJson(Map<String, dynamic> json) {
  return _AddEmailResponse.fromJson(json);
}

/// @nodoc
mixin _$AddEmailResponse {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this AddEmailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AddEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddEmailResponseCopyWith<AddEmailResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddEmailResponseCopyWith<$Res> {
  factory $AddEmailResponseCopyWith(
    AddEmailResponse value,
    $Res Function(AddEmailResponse) then,
  ) = _$AddEmailResponseCopyWithImpl<$Res, AddEmailResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$AddEmailResponseCopyWithImpl<$Res, $Val extends AddEmailResponse>
    implements $AddEmailResponseCopyWith<$Res> {
  _$AddEmailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddEmailResponse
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
abstract class _$$AddEmailResponseImplCopyWith<$Res>
    implements $AddEmailResponseCopyWith<$Res> {
  factory _$$AddEmailResponseImplCopyWith(
    _$AddEmailResponseImpl value,
    $Res Function(_$AddEmailResponseImpl) then,
  ) = __$$AddEmailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$AddEmailResponseImplCopyWithImpl<$Res>
    extends _$AddEmailResponseCopyWithImpl<$Res, _$AddEmailResponseImpl>
    implements _$$AddEmailResponseImplCopyWith<$Res> {
  __$$AddEmailResponseImplCopyWithImpl(
    _$AddEmailResponseImpl _value,
    $Res Function(_$AddEmailResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? message = freezed,
  }) {
    return _then(
      _$AddEmailResponseImpl(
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
class _$AddEmailResponseImpl implements _AddEmailResponse {
  const _$AddEmailResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'email') required this.email,
    @JsonKey(name: 'message') this.message,
  });

  factory _$AddEmailResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddEmailResponseImplFromJson(json);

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
    return 'AddEmailResponse(userId: $userId, email: $email, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddEmailResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, email, message);

  /// Create a copy of AddEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddEmailResponseImplCopyWith<_$AddEmailResponseImpl> get copyWith =>
      __$$AddEmailResponseImplCopyWithImpl<_$AddEmailResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AddEmailResponseImplToJson(this);
  }
}

abstract class _AddEmailResponse implements AddEmailResponse {
  const factory _AddEmailResponse({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'email') required final String email,
    @JsonKey(name: 'message') final String? message,
  }) = _$AddEmailResponseImpl;

  factory _AddEmailResponse.fromJson(Map<String, dynamic> json) =
      _$AddEmailResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'email')
  String get email;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of AddEmailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddEmailResponseImplCopyWith<_$AddEmailResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
