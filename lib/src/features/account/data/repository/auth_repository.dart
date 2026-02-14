import 'package:dio/dio.dart';
import 'package:garbage_out/src/constant/endpoint_constant.dart';
import 'package:garbage_out/src/features/account/domain/login_request.dart';
import 'package:garbage_out/src/features/account/domain/signup_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../utils/api_helper/dio_service.dart';
part 'auth_repository.g.dart';

class AuthRepository {
  const AuthRepository(this.ref);

  final Ref ref;

  DioService get _dioService => ref.read(dioServiceProvider);

  Future<Response> submitLoginData(LoginRequest loginRequest) async {
    final response = await _dioService.postHTTP(
      url: loginEndpoint,
      data: loginRequest.toJson(),
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Login failed: ${response.statusCode}');
    }
  }

  Future<Response> submitSignupData(SignupRequest signupRequest) async {
    final response = await _dioService.postHTTP(
      url: signupEndpoint,
      data: signupRequest.toJson(),
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Login failed: ${response.statusCode}');
    }
  }

}

@riverpod
AuthRepository authRepository(ref) => AuthRepository(ref);