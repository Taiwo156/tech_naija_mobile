import 'dart:async';
import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import '../network/api_exception.dart';
import '../network/request_response.dart';

mixin ErrorHandlerMixin {
  RequestResponse<T> handleError<T>(Object e, StackTrace stack, String location) {
    if (e is ApiException) return RequestResponse<T>(hasError: true, message: e.message);
    if (e is DioException) return _dioExceptionHandler(e, location);
    if (e is String) return RequestResponse<T>(hasError: true, message: e);
    log(e.toString(), error: e.runtimeType, time: DateTime.now(), zone: Zone.current, name: location);
    return const RequestResponse(hasError: true, message: 'An error occured');
  }

  RequestResponse<T> _dioExceptionHandler<T>(DioException e, String location) {
    if ([
      DioExceptionType.connectionTimeout,
      DioExceptionType.receiveTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.connectionError,
    ].contains(e.type)) {
      return RequestResponse<T>(hasError: true, message: 'Poor connection detected');
    }
    if ((e.response?.statusCode ?? 0) >= 500) {
      return RequestResponse<T>(hasError: true, message: 'Server Error');
    }
    if (e.response?.statusCode == 401) {
      return RequestResponse<T>(hasError: true, message: 'Unauthorized');
    }
    if (e.response?.statusCode == 404) {
      return RequestResponse<T>(hasError: true, message: 'Path not found');
    }
    if (e.type == DioExceptionType.badResponse) {
      if (kDebugMode) log(e.toString(), error: e.runtimeType, time: DateTime.now(), zone: Zone.current, name: location);
      return RequestResponse<T>(
        hasError: true,
        message: e.response?.data is String
            ? e.response?.data as String
            : ((e.response?.data as Map<String, dynamic>)['data'] as Map<String, dynamic>?)?['message'] as String? ??
                  ((e.response?.data as Map<String, dynamic>)['messages'] as List?)?.join(', ') ??
                  (e.response?.data as Map<String, dynamic>)['title'] as String,
      );
    }
    if ([DioExceptionType.unknown].contains(e.type)) {
      if (kDebugMode) log(e.toString(), error: e.runtimeType, time: DateTime.now(), zone: Zone.current, name: location);
      return RequestResponse<T>(hasError: true, message: 'No internet access');
    }
    return RequestResponse<T>(hasError: true, message: (e.response?.data as Map<String, dynamic>?)?['message'] as String? ?? 'Unknown error occured');
  }
}
