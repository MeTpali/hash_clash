// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_email_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AddEmailRequest _$AddEmailRequestFromJson(Map<String, dynamic> json) {
  return _AddEmailRequest.fromJson(json);
}

/// @nodoc
mixin _$AddEmailRequest {
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String get email => throw _privateConstructorUsedError;

  /// Serializes this AddEmailRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AddEmailRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddEmailRequestCopyWith<AddEmailRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddEmailRequestCopyWith<$Res> {
  factory $AddEmailRequestCopyWith(
    AddEmailRequest value,
    $Res Function(AddEmailRequest) then,
  ) = _$AddEmailRequestCopyWithImpl<$Res, AddEmailRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
  });
}

/// @nodoc
class _$AddEmailRequestCopyWithImpl<$Res, $Val extends AddEmailRequest>
    implements $AddEmailRequestCopyWith<$Res> {
  _$AddEmailRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddEmailRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? email = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AddEmailRequestImplCopyWith<$Res>
    implements $AddEmailRequestCopyWith<$Res> {
  factory _$$AddEmailRequestImplCopyWith(
    _$AddEmailRequestImpl value,
    $Res Function(_$AddEmailRequestImpl) then,
  ) = __$$AddEmailRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') int userId,
    @JsonKey(name: 'email') String email,
  });
}

/// @nodoc
class __$$AddEmailRequestImplCopyWithImpl<$Res>
    extends _$AddEmailRequestCopyWithImpl<$Res, _$AddEmailRequestImpl>
    implements _$$AddEmailRequestImplCopyWith<$Res> {
  __$$AddEmailRequestImplCopyWithImpl(
    _$AddEmailRequestImpl _value,
    $Res Function(_$AddEmailRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddEmailRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? email = null}) {
    return _then(
      _$AddEmailRequestImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AddEmailRequestImpl implements _AddEmailRequest {
  const _$AddEmailRequestImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'email') required this.email,
  });

  factory _$AddEmailRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddEmailRequestImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'email')
  final String email;

  @override
  String toString() {
    return 'AddEmailRequest(userId: $userId, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddEmailRequestImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, email);

  /// Create a copy of AddEmailRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddEmailRequestImplCopyWith<_$AddEmailRequestImpl> get copyWith =>
      __$$AddEmailRequestImplCopyWithImpl<_$AddEmailRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AddEmailRequestImplToJson(this);
  }
}

abstract class _AddEmailRequest implements AddEmailRequest {
  const factory _AddEmailRequest({
    @JsonKey(name: 'user_id') required final int userId,
    @JsonKey(name: 'email') required final String email,
  }) = _$AddEmailRequestImpl;

  factory _AddEmailRequest.fromJson(Map<String, dynamic> json) =
      _$AddEmailRequestImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'email')
  String get email;

  /// Create a copy of AddEmailRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddEmailRequestImplCopyWith<_$AddEmailRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
