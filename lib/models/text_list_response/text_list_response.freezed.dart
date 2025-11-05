// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextListResponse _$TextListResponseFromJson(Map<String, dynamic> json) {
  return _TextListResponse.fromJson(json);
}

/// @nodoc
mixin _$TextListResponse {
  @JsonKey(name: 'texts')
  List<TextModel> get texts => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_count')
  int get totalCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this TextListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextListResponseCopyWith<TextListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextListResponseCopyWith<$Res> {
  factory $TextListResponseCopyWith(
    TextListResponse value,
    $Res Function(TextListResponse) then,
  ) = _$TextListResponseCopyWithImpl<$Res, TextListResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'texts') List<TextModel> texts,
    @JsonKey(name: 'total_count') int totalCount,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class _$TextListResponseCopyWithImpl<$Res, $Val extends TextListResponse>
    implements $TextListResponseCopyWith<$Res> {
  _$TextListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? texts = null,
    Object? totalCount = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            texts: null == texts
                ? _value.texts
                : texts // ignore: cast_nullable_to_non_nullable
                      as List<TextModel>,
            totalCount: null == totalCount
                ? _value.totalCount
                : totalCount // ignore: cast_nullable_to_non_nullable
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
abstract class _$$TextListResponseImplCopyWith<$Res>
    implements $TextListResponseCopyWith<$Res> {
  factory _$$TextListResponseImplCopyWith(
    _$TextListResponseImpl value,
    $Res Function(_$TextListResponseImpl) then,
  ) = __$$TextListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'texts') List<TextModel> texts,
    @JsonKey(name: 'total_count') int totalCount,
    @JsonKey(name: 'message') String? message,
  });
}

/// @nodoc
class __$$TextListResponseImplCopyWithImpl<$Res>
    extends _$TextListResponseCopyWithImpl<$Res, _$TextListResponseImpl>
    implements _$$TextListResponseImplCopyWith<$Res> {
  __$$TextListResponseImplCopyWithImpl(
    _$TextListResponseImpl _value,
    $Res Function(_$TextListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? texts = null,
    Object? totalCount = null,
    Object? message = freezed,
  }) {
    return _then(
      _$TextListResponseImpl(
        texts: null == texts
            ? _value._texts
            : texts // ignore: cast_nullable_to_non_nullable
                  as List<TextModel>,
        totalCount: null == totalCount
            ? _value.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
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
class _$TextListResponseImpl implements _TextListResponse {
  const _$TextListResponseImpl({
    @JsonKey(name: 'texts') required final List<TextModel> texts,
    @JsonKey(name: 'total_count') required this.totalCount,
    @JsonKey(name: 'message') this.message,
  }) : _texts = texts;

  factory _$TextListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextListResponseImplFromJson(json);

  final List<TextModel> _texts;
  @override
  @JsonKey(name: 'texts')
  List<TextModel> get texts {
    if (_texts is EqualUnmodifiableListView) return _texts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_texts);
  }

  @override
  @JsonKey(name: 'total_count')
  final int totalCount;
  @override
  @JsonKey(name: 'message')
  final String? message;

  @override
  String toString() {
    return 'TextListResponse(texts: $texts, totalCount: $totalCount, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextListResponseImpl &&
            const DeepCollectionEquality().equals(other._texts, _texts) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_texts),
    totalCount,
    message,
  );

  /// Create a copy of TextListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextListResponseImplCopyWith<_$TextListResponseImpl> get copyWith =>
      __$$TextListResponseImplCopyWithImpl<_$TextListResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextListResponseImplToJson(this);
  }
}

abstract class _TextListResponse implements TextListResponse {
  const factory _TextListResponse({
    @JsonKey(name: 'texts') required final List<TextModel> texts,
    @JsonKey(name: 'total_count') required final int totalCount,
    @JsonKey(name: 'message') final String? message,
  }) = _$TextListResponseImpl;

  factory _TextListResponse.fromJson(Map<String, dynamic> json) =
      _$TextListResponseImpl.fromJson;

  @override
  @JsonKey(name: 'texts')
  List<TextModel> get texts;
  @override
  @JsonKey(name: 'total_count')
  int get totalCount;
  @override
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of TextListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextListResponseImplCopyWith<_$TextListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
