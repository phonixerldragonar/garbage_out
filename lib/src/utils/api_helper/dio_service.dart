import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../constant/app_exception_constant.dart';
import '../../exception/api_exceptions.dart';
import 'dio_provider.dart';

part 'dio_service.g.dart';

class DioService {
  const DioService(this.ref);

  final Ref ref;

  Dio get _dio => ref.read(dioProvider);

  Future<Response> getHTTP({
    required String url,
    Map<String, dynamic>? queryParam,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Response response = await _dio.get(
        url,
        queryParameters: queryParam,
        cancelToken: cancelToken,
        options: options,
      );
      debugPrint(
        "onGETHttp ===>>x statusCode==>${response.statusCode} res==>> ${response.data}",
      );
      return response;
    } on DioException catch (error) {
      final exception = handleApiError(error);
      debugPrint('onGETHttp DioException==>> error: ${exception.toString()} ');

      throw Exception();
    } on Exception catch (e) {
      log(
        'onGETHttp DioException Internal error-> possible [Parse error]-> ',
        error: e.toString(),
      );
      throw UnknownException();
    }
  }

  Future<Response> postHTTP({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParam,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Response response = await _dio.post(
        url,
        data: data,
        queryParameters: queryParam,
        options: options,
      );
      debugPrint(
        "onPOSTHttp ===>>x statusCode==>${response.statusCode} res==>> ${response.data}",
      );
      return response;
    } on DioException catch (error) {
      // Handle Ze Error
      final exception = handleApiError(error);
      debugPrint('onPOSTHttp DioException==>> error: ${exception.toString()} ');

      // throw Exception returned from handleApiError(error);
      throw exception;
    } on Exception catch (e) {
      log(
        'onPOSTHttp DioException Internal error-> possible [Parse error]-> ',
        error: e.toString(),
      );
      throw UnknownException();
    }
  }

  Future<Response> putHTTP({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParam,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Response response = await _dio.put(
        url,
        data: data,
        queryParameters: queryParam,
        options: options,
      );
      debugPrint(
        "onPUTHttp ===>>x statusCode==>${response.statusCode} res==>> ${response.data}",
      );
      return response;
    } on DioException catch (error) {
      // Handle Ze Error
      final exception = handleApiError(error);
      debugPrint('onPUTHttp DioException==>> error: ${exception.toString()} ');

      throw exception;
    } catch (e) {
      log(
        'onPUTHttp DioException Internal error-> possible [Parse error]-> ',
        error: e.toString(),
      );
      throw UnknownException();
    }
  }

  Future<Response> deleteHTTP({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParam,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Response response = await _dio.delete(
        url,
        data: data,
        queryParameters: queryParam,
        options: options,
      );
      debugPrint(
        "onDELETEHttp ===>>x statusCode==>${response.statusCode} res==>> ${response.data}",
      );
      return response;
    } on DioException catch (error) {
      // Handle Ze Error
      final exception = handleApiError(error);
      debugPrint(
        'onDELETEHttp DioException==>> error: ${exception.toString()} ',
      );

      // throw Exception returned from handleApiError(error);
      throw exception;
    } catch (e) {
      log(
        'onDELETEHttp DioException Internal error-> possible [Parse error]-> ',
        error: e.toString(),
      );

      // debugPrint('Error nu-> Internal error-> possible [Parse error] $e');
      throw UnknownException();
      // return ApiResponse(statusCode: 500, message: "Sorry something went wrong. Please try again later. [Parse error]" );
    }
  }

  Future<Response> patchHTTP({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParam,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Response response = await _dio.patch(
        url,
        data: data,
        queryParameters: queryParam,
        options: options,
      );
      debugPrint(
        "onDELETEHttp ===>>x statusCode==>${response.statusCode} res==>> ${response.data}",
      );
      return response;
    } on DioException catch (error) {
      // Handle Ze Error
      final exception = handleApiError(error);
      debugPrint(
        'onDELETEHttp DioException==>> error: ${exception.toString()} ',
      );

      // throw Exception returned from handleApiError(error);
      throw exception;
    } catch (e) {
      log(
        'onDELETEHttp DioException Internal error-> possible [Parse error]-> ',
        error: e.toString(),
      );

      // debugPrint('Error nu-> Internal error-> possible [Parse error] $e');
      throw UnknownException();
      // return ApiResponse(statusCode: 500, message: "Sorry something went wrong. Please try again later. [Parse error]" );
    }
  }

  AppException handleApiError(DioException zeDioException) {
    switch (zeDioException.type) {
      case DioExceptionType.connectionTimeout:
        return ConnectionTimeoutException();
      case DioExceptionType.sendTimeout:
        return SendTimeoutException();
      case DioExceptionType.receiveTimeout:
        return ReceiveTimeoutException();
      case DioExceptionType.badCertificate:
        return BadCertificateException();
      case DioExceptionType.badResponse:
        return handleDioBadResponseExceptionType(zeDioException);
      case DioExceptionType.cancel:
        return RequestCancelledException();
      case DioExceptionType.connectionError:
        return ConnectionErrorException();

      default:
        return UnknownException();
    }
  }

  AppException handleDioBadResponseExceptionType(DioException zeDioException) {
    String? apiErrorMessage =
        zeDioException.response?.data?[AppExceptionConstant.jsMessageKey] ?? "";
    switch (zeDioException.response?.statusCode) {
      //todo test cases: write test for null status code
      case 400:
        return Error400Exception(apiErrorMessage);
      case 401:
        return Error401Exception(apiErrorMessage);
      case 403:
        return Error403Exception(apiErrorMessage);
      case 404:
        return Error404Exception(apiErrorMessage);
      case 422:
        return Error422Exception(apiErrorMessage);
      case 500:
        return Error500Exception(apiErrorMessage);
      case 502:
        return Error502Exception(apiErrorMessage);

      default:
        return UnknownServerException(apiErrorMessage);
    }
  }
}

@riverpod
DioService dioService(ref) => DioService(ref);
