part of 'api_service.dart';

class DioApiService implements ApiService {
  late final Dio _dio;

  DioApiService() {
    _dio = Dio(BaseOptions(baseUrl: ApiUrls.baseUrl));
    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true, logPrint: (object) => log(object.toString())));
  }

  @override
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(path, queryParameters: queryParameters);
  }

  @override
  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) {
    return _dio.post(path, data: data, queryParameters: queryParameters);
  }

  @override
  Future<Response> put(String path, {dynamic data, Map<String, dynamic>? queryParameters}) {
    return _dio.put(path, data: data, queryParameters: queryParameters);
  }

  @override
  Future<Response> delete(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.delete(path, queryParameters: queryParameters);
  }
}
