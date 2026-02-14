

import 'package:garbage_out/src/features/account/data/repository/auth_repository.dart';
import 'package:garbage_out/src/features/account/domain/login_request.dart';
import 'package:garbage_out/src/features/account/domain/signup_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'login_view_model.g.dart';

@Riverpod()
class LoginViewModel extends _$LoginViewModel {
  @override
  FutureOr build() {
    return null;
  }

  AuthRepository get _authRepo => ref.read(authRepositoryProvider);

  Future<bool> submitLoginData(LoginRequest loginRequest) async {
    state = AsyncValue.loading();

    final result = await AsyncValue.guard(() async {
      final response = await _authRepo.submitLoginData(loginRequest);
      if (response.statusCode == 200) {
        return true; // success
      } else {
        throw Exception('Failed with status: ${response.statusCode}');
      }
    });

    state = result;

    return result.hasValue && result.value == true;
  }


  Future<bool> submitSignupData(SignupRequest signupRequest) async {
    state = AsyncValue.loading();

    final result = await AsyncValue.guard(() async {
      final response = await _authRepo.submitSignupData(signupRequest);
      if (response.statusCode == 200) {
        return true; // success
      } else {
        throw Exception('Failed with status: ${response.statusCode}');
      }
    });

    state = result;

    return result.hasValue && result.value == true;
  }

}