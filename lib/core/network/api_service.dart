import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:tech_naija_fm/core/constants/api_urls.dart';

part 'dio_api_service.dart';

abstract class ApiService {
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters});
  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters});
  Future<Response> put(String path, {dynamic data, Map<String, dynamic>? queryParameters});
  Future<Response> delete(String path, {Map<String, dynamic>? queryParameters});
}
