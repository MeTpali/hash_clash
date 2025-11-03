// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loggedOut,
    required TResult Function(int userId, String email, bool totpEnabled)
    emailVerificationRequired,
    required TResult Function(int userId) totpVerificationRequired,
    required TResult Function(int userId) sighnedIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loggedOut,
    TResult? Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult? Function(int userId)? totpVerificationRequired,
    TResult? Function(int userId)? sighnedIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loggedOut,
    TResult Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult Function(int userId)? totpVerificationRequired,
    TResult Function(int userId)? sighnedIn,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoggedOutAuthState value) loggedOut,
    required TResult Function(EmailVerificationRequiredAuthState value)
    emailVerificationRequired,
    required TResult Function(TotpVerificationRequiredAuthState value)
    totpVerificationRequired,
    required TResult Function(SighnedInAuthState value) sighnedIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoggedOutAuthState value)? loggedOut,
    TResult? Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult? Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult? Function(SighnedInAuthState value)? sighnedIn,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoggedOutAuthState value)? loggedOut,
    TResult Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult Function(SighnedInAuthState value)? sighnedIn,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoggedOutAuthStateImplCopyWith<$Res> {
  factory _$$LoggedOutAuthStateImplCopyWith(
    _$LoggedOutAuthStateImpl value,
    $Res Function(_$LoggedOutAuthStateImpl) then,
  ) = __$$LoggedOutAuthStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoggedOutAuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$LoggedOutAuthStateImpl>
    implements _$$LoggedOutAuthStateImplCopyWith<$Res> {
  __$$LoggedOutAuthStateImplCopyWithImpl(
    _$LoggedOutAuthStateImpl _value,
    $Res Function(_$LoggedOutAuthStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoggedOutAuthStateImpl implements LoggedOutAuthState {
  const _$LoggedOutAuthStateImpl();

  @override
  String toString() {
    return 'AuthState.loggedOut()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoggedOutAuthStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loggedOut,
    required TResult Function(int userId, String email, bool totpEnabled)
    emailVerificationRequired,
    required TResult Function(int userId) totpVerificationRequired,
    required TResult Function(int userId) sighnedIn,
  }) {
    return loggedOut();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loggedOut,
    TResult? Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult? Function(int userId)? totpVerificationRequired,
    TResult? Function(int userId)? sighnedIn,
  }) {
    return loggedOut?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loggedOut,
    TResult Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult Function(int userId)? totpVerificationRequired,
    TResult Function(int userId)? sighnedIn,
    required TResult orElse(),
  }) {
    if (loggedOut != null) {
      return loggedOut();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoggedOutAuthState value) loggedOut,
    required TResult Function(EmailVerificationRequiredAuthState value)
    emailVerificationRequired,
    required TResult Function(TotpVerificationRequiredAuthState value)
    totpVerificationRequired,
    required TResult Function(SighnedInAuthState value) sighnedIn,
  }) {
    return loggedOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoggedOutAuthState value)? loggedOut,
    TResult? Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult? Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult? Function(SighnedInAuthState value)? sighnedIn,
  }) {
    return loggedOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoggedOutAuthState value)? loggedOut,
    TResult Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult Function(SighnedInAuthState value)? sighnedIn,
    required TResult orElse(),
  }) {
    if (loggedOut != null) {
      return loggedOut(this);
    }
    return orElse();
  }
}

abstract class LoggedOutAuthState implements AuthState {
  const factory LoggedOutAuthState() = _$LoggedOutAuthStateImpl;
}

/// @nodoc
abstract class _$$EmailVerificationRequiredAuthStateImplCopyWith<$Res> {
  factory _$$EmailVerificationRequiredAuthStateImplCopyWith(
    _$EmailVerificationRequiredAuthStateImpl value,
    $Res Function(_$EmailVerificationRequiredAuthStateImpl) then,
  ) = __$$EmailVerificationRequiredAuthStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int userId, String email, bool totpEnabled});
}

/// @nodoc
class __$$EmailVerificationRequiredAuthStateImplCopyWithImpl<$Res>
    extends
        _$AuthStateCopyWithImpl<$Res, _$EmailVerificationRequiredAuthStateImpl>
    implements _$$EmailVerificationRequiredAuthStateImplCopyWith<$Res> {
  __$$EmailVerificationRequiredAuthStateImplCopyWithImpl(
    _$EmailVerificationRequiredAuthStateImpl _value,
    $Res Function(_$EmailVerificationRequiredAuthStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? totpEnabled = null,
  }) {
    return _then(
      _$EmailVerificationRequiredAuthStateImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        totpEnabled: null == totpEnabled
            ? _value.totpEnabled
            : totpEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$EmailVerificationRequiredAuthStateImpl
    implements EmailVerificationRequiredAuthState {
  const _$EmailVerificationRequiredAuthStateImpl({
    required this.userId,
    required this.email,
    required this.totpEnabled,
  });

  @override
  final int userId;
  @override
  final String email;
  @override
  final bool totpEnabled;

  @override
  String toString() {
    return 'AuthState.emailVerificationRequired(userId: $userId, email: $email, totpEnabled: $totpEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailVerificationRequiredAuthStateImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.totpEnabled, totpEnabled) ||
                other.totpEnabled == totpEnabled));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, email, totpEnabled);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmailVerificationRequiredAuthStateImplCopyWith<
    _$EmailVerificationRequiredAuthStateImpl
  >
  get copyWith =>
      __$$EmailVerificationRequiredAuthStateImplCopyWithImpl<
        _$EmailVerificationRequiredAuthStateImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loggedOut,
    required TResult Function(int userId, String email, bool totpEnabled)
    emailVerificationRequired,
    required TResult Function(int userId) totpVerificationRequired,
    required TResult Function(int userId) sighnedIn,
  }) {
    return emailVerificationRequired(userId, email, totpEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loggedOut,
    TResult? Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult? Function(int userId)? totpVerificationRequired,
    TResult? Function(int userId)? sighnedIn,
  }) {
    return emailVerificationRequired?.call(userId, email, totpEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loggedOut,
    TResult Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult Function(int userId)? totpVerificationRequired,
    TResult Function(int userId)? sighnedIn,
    required TResult orElse(),
  }) {
    if (emailVerificationRequired != null) {
      return emailVerificationRequired(userId, email, totpEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoggedOutAuthState value) loggedOut,
    required TResult Function(EmailVerificationRequiredAuthState value)
    emailVerificationRequired,
    required TResult Function(TotpVerificationRequiredAuthState value)
    totpVerificationRequired,
    required TResult Function(SighnedInAuthState value) sighnedIn,
  }) {
    return emailVerificationRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoggedOutAuthState value)? loggedOut,
    TResult? Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult? Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult? Function(SighnedInAuthState value)? sighnedIn,
  }) {
    return emailVerificationRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoggedOutAuthState value)? loggedOut,
    TResult Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult Function(SighnedInAuthState value)? sighnedIn,
    required TResult orElse(),
  }) {
    if (emailVerificationRequired != null) {
      return emailVerificationRequired(this);
    }
    return orElse();
  }
}

abstract class EmailVerificationRequiredAuthState implements AuthState {
  const factory EmailVerificationRequiredAuthState({
    required final int userId,
    required final String email,
    required final bool totpEnabled,
  }) = _$EmailVerificationRequiredAuthStateImpl;

  int get userId;
  String get email;
  bool get totpEnabled;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmailVerificationRequiredAuthStateImplCopyWith<
    _$EmailVerificationRequiredAuthStateImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TotpVerificationRequiredAuthStateImplCopyWith<$Res> {
  factory _$$TotpVerificationRequiredAuthStateImplCopyWith(
    _$TotpVerificationRequiredAuthStateImpl value,
    $Res Function(_$TotpVerificationRequiredAuthStateImpl) then,
  ) = __$$TotpVerificationRequiredAuthStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int userId});
}

/// @nodoc
class __$$TotpVerificationRequiredAuthStateImplCopyWithImpl<$Res>
    extends
        _$AuthStateCopyWithImpl<$Res, _$TotpVerificationRequiredAuthStateImpl>
    implements _$$TotpVerificationRequiredAuthStateImplCopyWith<$Res> {
  __$$TotpVerificationRequiredAuthStateImplCopyWithImpl(
    _$TotpVerificationRequiredAuthStateImpl _value,
    $Res Function(_$TotpVerificationRequiredAuthStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null}) {
    return _then(
      _$TotpVerificationRequiredAuthStateImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$TotpVerificationRequiredAuthStateImpl
    implements TotpVerificationRequiredAuthState {
  const _$TotpVerificationRequiredAuthStateImpl({required this.userId});

  @override
  final int userId;

  @override
  String toString() {
    return 'AuthState.totpVerificationRequired(userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpVerificationRequiredAuthStateImpl &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpVerificationRequiredAuthStateImplCopyWith<
    _$TotpVerificationRequiredAuthStateImpl
  >
  get copyWith =>
      __$$TotpVerificationRequiredAuthStateImplCopyWithImpl<
        _$TotpVerificationRequiredAuthStateImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loggedOut,
    required TResult Function(int userId, String email, bool totpEnabled)
    emailVerificationRequired,
    required TResult Function(int userId) totpVerificationRequired,
    required TResult Function(int userId) sighnedIn,
  }) {
    return totpVerificationRequired(userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loggedOut,
    TResult? Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult? Function(int userId)? totpVerificationRequired,
    TResult? Function(int userId)? sighnedIn,
  }) {
    return totpVerificationRequired?.call(userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loggedOut,
    TResult Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult Function(int userId)? totpVerificationRequired,
    TResult Function(int userId)? sighnedIn,
    required TResult orElse(),
  }) {
    if (totpVerificationRequired != null) {
      return totpVerificationRequired(userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoggedOutAuthState value) loggedOut,
    required TResult Function(EmailVerificationRequiredAuthState value)
    emailVerificationRequired,
    required TResult Function(TotpVerificationRequiredAuthState value)
    totpVerificationRequired,
    required TResult Function(SighnedInAuthState value) sighnedIn,
  }) {
    return totpVerificationRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoggedOutAuthState value)? loggedOut,
    TResult? Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult? Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult? Function(SighnedInAuthState value)? sighnedIn,
  }) {
    return totpVerificationRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoggedOutAuthState value)? loggedOut,
    TResult Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult Function(SighnedInAuthState value)? sighnedIn,
    required TResult orElse(),
  }) {
    if (totpVerificationRequired != null) {
      return totpVerificationRequired(this);
    }
    return orElse();
  }
}

abstract class TotpVerificationRequiredAuthState implements AuthState {
  const factory TotpVerificationRequiredAuthState({required final int userId}) =
      _$TotpVerificationRequiredAuthStateImpl;

  int get userId;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpVerificationRequiredAuthStateImplCopyWith<
    _$TotpVerificationRequiredAuthStateImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SighnedInAuthStateImplCopyWith<$Res> {
  factory _$$SighnedInAuthStateImplCopyWith(
    _$SighnedInAuthStateImpl value,
    $Res Function(_$SighnedInAuthStateImpl) then,
  ) = __$$SighnedInAuthStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int userId});
}

/// @nodoc
class __$$SighnedInAuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SighnedInAuthStateImpl>
    implements _$$SighnedInAuthStateImplCopyWith<$Res> {
  __$$SighnedInAuthStateImplCopyWithImpl(
    _$SighnedInAuthStateImpl _value,
    $Res Function(_$SighnedInAuthStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null}) {
    return _then(
      _$SighnedInAuthStateImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$SighnedInAuthStateImpl implements SighnedInAuthState {
  const _$SighnedInAuthStateImpl({required this.userId});

  @override
  final int userId;

  @override
  String toString() {
    return 'AuthState.sighnedIn(userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SighnedInAuthStateImpl &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SighnedInAuthStateImplCopyWith<_$SighnedInAuthStateImpl> get copyWith =>
      __$$SighnedInAuthStateImplCopyWithImpl<_$SighnedInAuthStateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loggedOut,
    required TResult Function(int userId, String email, bool totpEnabled)
    emailVerificationRequired,
    required TResult Function(int userId) totpVerificationRequired,
    required TResult Function(int userId) sighnedIn,
  }) {
    return sighnedIn(userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loggedOut,
    TResult? Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult? Function(int userId)? totpVerificationRequired,
    TResult? Function(int userId)? sighnedIn,
  }) {
    return sighnedIn?.call(userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loggedOut,
    TResult Function(int userId, String email, bool totpEnabled)?
    emailVerificationRequired,
    TResult Function(int userId)? totpVerificationRequired,
    TResult Function(int userId)? sighnedIn,
    required TResult orElse(),
  }) {
    if (sighnedIn != null) {
      return sighnedIn(userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoggedOutAuthState value) loggedOut,
    required TResult Function(EmailVerificationRequiredAuthState value)
    emailVerificationRequired,
    required TResult Function(TotpVerificationRequiredAuthState value)
    totpVerificationRequired,
    required TResult Function(SighnedInAuthState value) sighnedIn,
  }) {
    return sighnedIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoggedOutAuthState value)? loggedOut,
    TResult? Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult? Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult? Function(SighnedInAuthState value)? sighnedIn,
  }) {
    return sighnedIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoggedOutAuthState value)? loggedOut,
    TResult Function(EmailVerificationRequiredAuthState value)?
    emailVerificationRequired,
    TResult Function(TotpVerificationRequiredAuthState value)?
    totpVerificationRequired,
    TResult Function(SighnedInAuthState value)? sighnedIn,
    required TResult orElse(),
  }) {
    if (sighnedIn != null) {
      return sighnedIn(this);
    }
    return orElse();
  }
}

abstract class SighnedInAuthState implements AuthState {
  const factory SighnedInAuthState({required final int userId}) =
      _$SighnedInAuthStateImpl;

  int get userId;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SighnedInAuthStateImplCopyWith<_$SighnedInAuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
