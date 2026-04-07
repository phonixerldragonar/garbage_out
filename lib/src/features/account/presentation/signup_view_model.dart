import 'package:garbage_out/src/features/account/domain/signup_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/repository/api_auth_repository.dart';
import '../data/repository/auth_repository.dart';
part 'signup_view_model.g.dart';

@Riverpod()
class SignupViewModel extends _$SignupViewModel {
  @override
  FutureOr build() {
    return null;
  }

  AuthRepository get _authRepo => ref.read(authRepositoryProvider);

  Future<bool> submitSignupData(SignupRequest signupRequest) async {
    state = AsyncValue.loading();

    final result = await AsyncValue.guard(() async {
      final response = await _authRepo.signup(signupRequest);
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