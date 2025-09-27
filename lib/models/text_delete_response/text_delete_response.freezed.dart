// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_delete_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextDeleteResponse _$TextDeleteResponseFromJson(Map<String, dynamic> json) {
  return _TextDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$TextDeleteResponse {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this TextDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextDeleteResponseCopyWith<TextDeleteResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextDeleteResponseCopyWith<$Res> {
  factory $TextDeleteResponseCopyWith(
    TextDeleteResponse value,
    $Res Function(TextDeleteResponse) then,
  ) = _$TextDeleteResponseCopyWithImpl<$Res, TextDeleteResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$TextDeleteResponseCopyWithImpl<$Res, $Val extends TextDeleteResponse>
    implements $TextDeleteResponseCopyWith<$Res> {
  _$TextDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? message = freezed}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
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
abstract class _$$TextDeleteResponseImplCopyWith<$Res>
    implements $TextDeleteResponseCopyWith<$Res> {
  factory _$$TextDeleteResponseImplCopyWith(
    _$TextDeleteResponseImpl value,
    $Res Function(_$TextDeleteResponseImpl) then,
  ) = __$$TextDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int id,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$TextDeleteResponseImplCopyWithImpl<$Res>
    extends _$TextDeleteResponseCopyWithImpl<$Res, _$TextDeleteResponseImpl>
    implements _$$TextDeleteResponseImplCopyWith<$Res> {
  __$$TextDeleteResponseImplCopyWithImpl(
    _$TextDeleteResponseImpl _value,
    $Res Function(_$TextDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? message = freezed}) {
    return _then(
      _$TextDeleteResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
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
class _$TextDeleteResponseImpl implements _TextDeleteResponse {
  const _$TextDeleteResponseImpl({
    @JsonKey(name: 'id') required this.id,
    @JsonKey(name: 'message') this.message,
  });

  factory _$TextDeleteResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextDeleteResponseImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'TextDeleteResponse(id: $id, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextDeleteResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, message);

  /// Create a copy of TextDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextDeleteResponseImplCopyWith<_$TextDeleteResponseImpl> get copyWith =>
      __$$TextDeleteResponseImplCopyWithImpl<_$TextDeleteResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextDeleteResponseImplToJson(this);
  }
}

abstract class _TextDeleteResponse implements TextDeleteResponse {
  const factory _TextDeleteResponse({
    @JsonKey(name: 'id') required final int id,
    @JsonKey(name: 'message') final String? message,
  }) = _$TextDeleteResponseImpl;

  factory _TextDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$TextDeleteResponseImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of TextDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextDeleteResponseImplCopyWith<_$TextDeleteResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
