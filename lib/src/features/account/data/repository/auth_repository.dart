import 'package:dio/dio.dart';

import '../../domain/login_request.dart';
import '../../domain/signup_request.dart';

abstract class AuthRepository {
  Future<Response> login(LoginRequest request);
  Future<Response> signup(SignupRequest request);
}
