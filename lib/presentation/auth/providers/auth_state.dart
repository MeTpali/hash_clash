import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.loggedOut() = LoggedOutAuthState;

  const factory AuthState.emailVerificationRequired({
    required int userId,
    required String email,
    required bool totpEnabled,
  }) = EmailVerificationRequiredAuthState;

  const factory AuthState.totpVerificationRequired({required int userId}) =
      TotpVerificationRequiredAuthState;

  const factory AuthState.sighnedIn({required int userId}) = SighnedInAuthState;
}
