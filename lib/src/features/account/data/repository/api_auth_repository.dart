import '../../domain/signup_request.dart';
import 'auth_repository.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../constant/endpoint_constant.dart';
import '../../../../utils/api_helper/dio_service.dart';
import '../../domain/login_request.dart';
part 'api_auth_repository.g.dart';

class ApiAuthRepository implements AuthRepository {
  const ApiAuthRepository(this.ref);

  final Ref ref;

  DioService get _dioService => ref.read(dioServiceProvider);

  @override
  Future<Response> login(LoginRequest request) async {
    final response = await _dioService.postHTTP(
      url: loginEndpoint,
      data: request.toJson(),
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Login failed: ${response.statusCode}');
    }
  }

  @override
  Future<Response> signup(SignupRequest request) async {
    final response = await _dioService.postHTTP(
      url: signupEndpoint,
      data: request.toJson(),
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Signup failed: ${response.statusCode}');
    }
  }
}


@riverpod
AuthRepository authRepository(ref) => ApiAuthRepository(ref);
