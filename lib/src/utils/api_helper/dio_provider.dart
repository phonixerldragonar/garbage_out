import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../constant/endpoint_constant.dart';
part 'dio_provider.g.dart';

final BaseOptions opts = BaseOptions(
  baseUrl: baseEndpoint,
  responseType: ResponseType.json,
  receiveDataWhenStatusError: true,
  connectTimeout: const Duration(seconds: 30),
  receiveTimeout: const Duration(seconds: 30),
  headers: {"Accept": "application/json, */*", "Connection": "keep-alive"},
  contentType: "application/json",
);

@riverpod
Dio dio(ref) {
  final dio = Dio();
  dio.options = opts;
  return dio;
}
