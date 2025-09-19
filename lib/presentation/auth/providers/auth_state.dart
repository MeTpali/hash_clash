import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.loggedOut() = LoggedOutAuthState;

  const factory AuthState.sighnedIn({required int userId}) = SighnedInAuthState;
}
