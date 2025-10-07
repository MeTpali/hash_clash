// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ProfileState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )
    user,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleProfileState value) idle,
    required TResult Function(UserProfileState value) user,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleProfileState value)? idle,
    TResult? Function(UserProfileState value)? user,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleProfileState value)? idle,
    TResult Function(UserProfileState value)? user,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
    ProfileState value,
    $Res Function(ProfileState) then,
  ) = _$ProfileStateCopyWithImpl<$Res, ProfileState>;
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res, $Val extends ProfileState>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleProfileStateImplCopyWith<$Res> {
  factory _$$IdleProfileStateImplCopyWith(
    _$IdleProfileStateImpl value,
    $Res Function(_$IdleProfileStateImpl) then,
  ) = __$$IdleProfileStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleProfileStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$IdleProfileStateImpl>
    implements _$$IdleProfileStateImplCopyWith<$Res> {
  __$$IdleProfileStateImplCopyWithImpl(
    _$IdleProfileStateImpl _value,
    $Res Function(_$IdleProfileStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$IdleProfileStateImpl implements IdleProfileState {
  const _$IdleProfileStateImpl();

  @override
  String toString() {
    return 'ProfileState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleProfileStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )
    user,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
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
    required TResult Function(IdleProfileState value) idle,
    required TResult Function(UserProfileState value) user,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleProfileState value)? idle,
    TResult? Function(UserProfileState value)? user,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleProfileState value)? idle,
    TResult Function(UserProfileState value)? user,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class IdleProfileState implements ProfileState {
  const factory IdleProfileState() = _$IdleProfileStateImpl;
}

/// @nodoc
abstract class _$$UserProfileStateImplCopyWith<$Res> {
  factory _$$UserProfileStateImplCopyWith(
    _$UserProfileStateImpl value,
    $Res Function(_$UserProfileStateImpl) then,
  ) = __$$UserProfileStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    int id,
    String username,
    UserType type,
    bool isEmailConfirmed,
    bool isTotpConfirmed,
    String? email,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$UserProfileStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$UserProfileStateImpl>
    implements _$$UserProfileStateImplCopyWith<$Res> {
  __$$UserProfileStateImplCopyWithImpl(
    _$UserProfileStateImpl _value,
    $Res Function(_$UserProfileStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? type = null,
    Object? isEmailConfirmed = null,
    Object? isTotpConfirmed = null,
    Object? email = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$UserProfileStateImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        username: null == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as UserType,
        isEmailConfirmed: null == isEmailConfirmed
            ? _value.isEmailConfirmed
            : isEmailConfirmed // ignore: cast_nullable_to_non_nullable
                  as bool,
        isTotpConfirmed: null == isTotpConfirmed
            ? _value.isTotpConfirmed
            : isTotpConfirmed // ignore: cast_nullable_to_non_nullable
                  as bool,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

class _$UserProfileStateImpl implements UserProfileState {
  const _$UserProfileStateImpl({
    required this.id,
    required this.username,
    required this.type,
    required this.isEmailConfirmed,
    required this.isTotpConfirmed,
    this.email,
    this.createdAt,
  });

  @override
  final int id;
  @override
  final String username;
  @override
  final UserType type;
  @override
  final bool isEmailConfirmed;
  @override
  final bool isTotpConfirmed;
  @override
  final String? email;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ProfileState.user(id: $id, username: $username, type: $type, isEmailConfirmed: $isEmailConfirmed, isTotpConfirmed: $isTotpConfirmed, email: $email, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileStateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isEmailConfirmed, isEmailConfirmed) ||
                other.isEmailConfirmed == isEmailConfirmed) &&
            (identical(other.isTotpConfirmed, isTotpConfirmed) ||
                other.isTotpConfirmed == isTotpConfirmed) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    username,
    type,
    isEmailConfirmed,
    isTotpConfirmed,
    email,
    createdAt,
  );

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileStateImplCopyWith<_$UserProfileStateImpl> get copyWith =>
      __$$UserProfileStateImplCopyWithImpl<_$UserProfileStateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )
    user,
  }) {
    return user(
      id,
      username,
      type,
      isEmailConfirmed,
      isTotpConfirmed,
      email,
      createdAt,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
  }) {
    return user?.call(
      id,
      username,
      type,
      isEmailConfirmed,
      isTotpConfirmed,
      email,
      createdAt,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      int id,
      String username,
      UserType type,
      bool isEmailConfirmed,
      bool isTotpConfirmed,
      String? email,
      DateTime? createdAt,
    )?
    user,
    required TResult orElse(),
  }) {
    if (user != null) {
      return user(
        id,
        username,
        type,
        isEmailConfirmed,
        isTotpConfirmed,
        email,
        createdAt,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IdleProfileState value) idle,
    required TResult Function(UserProfileState value) user,
  }) {
    return user(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IdleProfileState value)? idle,
    TResult? Function(UserProfileState value)? user,
  }) {
    return user?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IdleProfileState value)? idle,
    TResult Function(UserProfileState value)? user,
    required TResult orElse(),
  }) {
    if (user != null) {
      return user(this);
    }
    return orElse();
  }
}

abstract class UserProfileState implements ProfileState {
  const factory UserProfileState({
    required final int id,
    required final String username,
    required final UserType type,
    required final bool isEmailConfirmed,
    required final bool isTotpConfirmed,
    final String? email,
    final DateTime? createdAt,
  }) = _$UserProfileStateImpl;

  int get id;
  String get username;
  UserType get type;
  bool get isEmailConfirmed;
  bool get isTotpConfirmed;
  String? get email;
  DateTime? get createdAt;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileStateImplCopyWith<_$UserProfileStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
