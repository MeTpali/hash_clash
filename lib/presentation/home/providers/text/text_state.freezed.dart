// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TextState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(TextModel text) adding,
    required TResult Function(TextModel text) updating,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(TextModel text)? adding,
    TResult? Function(TextModel text)? updating,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(TextModel text)? adding,
    TResult Function(TextModel text)? updating,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleTextState value) idle,
    required TResult Function(LoadingTextState value) loading,
    required TResult Function(AddingTextState value) adding,
    required TResult Function(UpdatingTextState value) updating,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleTextState value)? idle,
    TResult? Function(LoadingTextState value)? loading,
    TResult? Function(AddingTextState value)? adding,
    TResult? Function(UpdatingTextState value)? updating,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleTextState value)? idle,
    TResult Function(LoadingTextState value)? loading,
    TResult Function(AddingTextState value)? adding,
    TResult Function(UpdatingTextState value)? updating,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextStateCopyWith<$Res> {
  factory $TextStateCopyWith(TextState value, $Res Function(TextState) then) =
      _$TextStateCopyWithImpl<$Res, TextState>;
}

/// @nodoc
class _$TextStateCopyWithImpl<$Res, $Val extends TextState>
    implements $TextStateCopyWith<$Res> {
  _$TextStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleTextStateImplCopyWith<$Res> {
  factory _$$IdleTextStateImplCopyWith(
    _$IdleTextStateImpl value,
    $Res Function(_$IdleTextStateImpl) then,
  ) = __$$IdleTextStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleTextStateImplCopyWithImpl<$Res>
    extends _$TextStateCopyWithImpl<$Res, _$IdleTextStateImpl>
    implements _$$IdleTextStateImplCopyWith<$Res> {
  __$$IdleTextStateImplCopyWithImpl(
    _$IdleTextStateImpl _value,
    $Res Function(_$IdleTextStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$IdleTextStateImpl implements IdleTextState {
  const _$IdleTextStateImpl();

  @override
  String toString() {
    return 'TextState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleTextStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(TextModel text) adding,
    required TResult Function(TextModel text) updating,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(TextModel text)? adding,
    TResult? Function(TextModel text)? updating,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(TextModel text)? adding,
    TResult Function(TextModel text)? updating,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleTextState value) idle,
    required TResult Function(LoadingTextState value) loading,
    required TResult Function(AddingTextState value) adding,
    required TResult Function(UpdatingTextState value) updating,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleTextState value)? idle,
    TResult? Function(LoadingTextState value)? loading,
    TResult? Function(AddingTextState value)? adding,
    TResult? Function(UpdatingTextState value)? updating,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleTextState value)? idle,
    TResult Function(LoadingTextState value)? loading,
    TResult Function(AddingTextState value)? adding,
    TResult Function(UpdatingTextState value)? updating,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class IdleTextState implements TextState {
  const factory IdleTextState() = _$IdleTextStateImpl;
}

/// @nodoc
abstract class _$$LoadingTextStateImplCopyWith<$Res> {
  factory _$$LoadingTextStateImplCopyWith(
    _$LoadingTextStateImpl value,
    $Res Function(_$LoadingTextStateImpl) then,
  ) = __$$LoadingTextStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingTextStateImplCopyWithImpl<$Res>
    extends _$TextStateCopyWithImpl<$Res, _$LoadingTextStateImpl>
    implements _$$LoadingTextStateImplCopyWith<$Res> {
  __$$LoadingTextStateImplCopyWithImpl(
    _$LoadingTextStateImpl _value,
    $Res Function(_$LoadingTextStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingTextStateImpl implements LoadingTextState {
  const _$LoadingTextStateImpl();

  @override
  String toString() {
    return 'TextState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingTextStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(TextModel text) adding,
    required TResult Function(TextModel text) updating,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(TextModel text)? adding,
    TResult? Function(TextModel text)? updating,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(TextModel text)? adding,
    TResult Function(TextModel text)? updating,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleTextState value) idle,
    required TResult Function(LoadingTextState value) loading,
    required TResult Function(AddingTextState value) adding,
    required TResult Function(UpdatingTextState value) updating,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleTextState value)? idle,
    TResult? Function(LoadingTextState value)? loading,
    TResult? Function(AddingTextState value)? adding,
    TResult? Function(UpdatingTextState value)? updating,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleTextState value)? idle,
    TResult Function(LoadingTextState value)? loading,
    TResult Function(AddingTextState value)? adding,
    TResult Function(UpdatingTextState value)? updating,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class LoadingTextState implements TextState {
  const factory LoadingTextState() = _$LoadingTextStateImpl;
}

/// @nodoc
abstract class _$$AddingTextStateImplCopyWith<$Res> {
  factory _$$AddingTextStateImplCopyWith(
    _$AddingTextStateImpl value,
    $Res Function(_$AddingTextStateImpl) then,
  ) = __$$AddingTextStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TextModel text});

  $TextModelCopyWith<$Res> get text;
}

/// @nodoc
class __$$AddingTextStateImplCopyWithImpl<$Res>
    extends _$TextStateCopyWithImpl<$Res, _$AddingTextStateImpl>
    implements _$$AddingTextStateImplCopyWith<$Res> {
  __$$AddingTextStateImplCopyWithImpl(
    _$AddingTextStateImpl _value,
    $Res Function(_$AddingTextStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null}) {
    return _then(
      _$AddingTextStateImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as TextModel,
      ),
    );
  }

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TextModelCopyWith<$Res> get text {
    return $TextModelCopyWith<$Res>(_value.text, (value) {
      return _then(_value.copyWith(text: value));
    });
  }
}

/// @nodoc

class _$AddingTextStateImpl implements AddingTextState {
  const _$AddingTextStateImpl({required this.text});

  @override
  final TextModel text;

  @override
  String toString() {
    return 'TextState.adding(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddingTextStateImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddingTextStateImplCopyWith<_$AddingTextStateImpl> get copyWith =>
      __$$AddingTextStateImplCopyWithImpl<_$AddingTextStateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(TextModel text) adding,
    required TResult Function(TextModel text) updating,
  }) {
    return adding(text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(TextModel text)? adding,
    TResult? Function(TextModel text)? updating,
  }) {
    return adding?.call(text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(TextModel text)? adding,
    TResult Function(TextModel text)? updating,
    required TResult orElse(),
  }) {
    if (adding != null) {
      return adding(text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleTextState value) idle,
    required TResult Function(LoadingTextState value) loading,
    required TResult Function(AddingTextState value) adding,
    required TResult Function(UpdatingTextState value) updating,
  }) {
    return adding(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleTextState value)? idle,
    TResult? Function(LoadingTextState value)? loading,
    TResult? Function(AddingTextState value)? adding,
    TResult? Function(UpdatingTextState value)? updating,
  }) {
    return adding?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleTextState value)? idle,
    TResult Function(LoadingTextState value)? loading,
    TResult Function(AddingTextState value)? adding,
    TResult Function(UpdatingTextState value)? updating,
    required TResult orElse(),
  }) {
    if (adding != null) {
      return adding(this);
    }
    return orElse();
  }
}

abstract class AddingTextState implements TextState {
  const factory AddingTextState({required final TextModel text}) =
      _$AddingTextStateImpl;

  TextModel get text;

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddingTextStateImplCopyWith<_$AddingTextStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatingTextStateImplCopyWith<$Res> {
  factory _$$UpdatingTextStateImplCopyWith(
    _$UpdatingTextStateImpl value,
    $Res Function(_$UpdatingTextStateImpl) then,
  ) = __$$UpdatingTextStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TextModel text});

  $TextModelCopyWith<$Res> get text;
}

/// @nodoc
class __$$UpdatingTextStateImplCopyWithImpl<$Res>
    extends _$TextStateCopyWithImpl<$Res, _$UpdatingTextStateImpl>
    implements _$$UpdatingTextStateImplCopyWith<$Res> {
  __$$UpdatingTextStateImplCopyWithImpl(
    _$UpdatingTextStateImpl _value,
    $Res Function(_$UpdatingTextStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null}) {
    return _then(
      _$UpdatingTextStateImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as TextModel,
      ),
    );
  }

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TextModelCopyWith<$Res> get text {
    return $TextModelCopyWith<$Res>(_value.text, (value) {
      return _then(_value.copyWith(text: value));
    });
  }
}

/// @nodoc

class _$UpdatingTextStateImpl implements UpdatingTextState {
  const _$UpdatingTextStateImpl({required this.text});

  @override
  final TextModel text;

  @override
  String toString() {
    return 'TextState.updating(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatingTextStateImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatingTextStateImplCopyWith<_$UpdatingTextStateImpl> get copyWith =>
      __$$UpdatingTextStateImplCopyWithImpl<_$UpdatingTextStateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(TextModel text) adding,
    required TResult Function(TextModel text) updating,
  }) {
    return updating(text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(TextModel text)? adding,
    TResult? Function(TextModel text)? updating,
  }) {
    return updating?.call(text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(TextModel text)? adding,
    TResult Function(TextModel text)? updating,
    required TResult orElse(),
  }) {
    if (updating != null) {
      return updating(text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleTextState value) idle,
    required TResult Function(LoadingTextState value) loading,
    required TResult Function(AddingTextState value) adding,
    required TResult Function(UpdatingTextState value) updating,
  }) {
    return updating(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleTextState value)? idle,
    TResult? Function(LoadingTextState value)? loading,
    TResult? Function(AddingTextState value)? adding,
    TResult? Function(UpdatingTextState value)? updating,
  }) {
    return updating?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleTextState value)? idle,
    TResult Function(LoadingTextState value)? loading,
    TResult Function(AddingTextState value)? adding,
    TResult Function(UpdatingTextState value)? updating,
    required TResult orElse(),
  }) {
    if (updating != null) {
      return updating(this);
    }
    return orElse();
  }
}

abstract class UpdatingTextState implements TextState {
  const factory UpdatingTextState({required final TextModel text}) =
      _$UpdatingTextStateImpl;

  TextModel get text;

  /// Create a copy of TextState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatingTextStateImplCopyWith<_$UpdatingTextStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
