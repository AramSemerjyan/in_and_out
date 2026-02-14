import 'package:dio/dio.dart';
import 'package:in_and_out_20_min_adventure/utils/app_logger.dart';
import 'package:injectable/injectable.dart';

import '../../Constants/app_configuration.dart';

abstract class ApiServiceBase {
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });
}

@Injectable(as: ApiServiceBase)
class ApiService implements ApiServiceBase {
  ApiService() : _dio = _createDio();

  final Dio _dio;

  static Dio _createDio() {
    return Dio(
      BaseOptions(
        baseUrl: AppConfiguration.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        responseType: ResponseType.json,
        headers: <String, dynamic>{
          Headers.contentTypeHeader: Headers.jsonContentType,
          Headers.acceptHeader: Headers.jsonContentType,
        },
      ),
    )..interceptors.add(LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: false,
        responseHeader: false,
        requestHeader: false,
      ));
  }

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    return _runRequest<T>(
      () => _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      ),
    );
  }

  Future<Response<T>> _runRequest<T>(
    Future<Response<T>> Function() request,
  ) async {
    try {
      AppLogger.success(
        'API request: ${request.toString()}',
        title: 'API Request',
      );
      return await request();
    } catch (error) {
      AppLogger.error(
        'API request error: $error',
        title: 'API Error',
        parameters: <String, Object?>{'error': error.toString()},
      );
      rethrow;
    }
  }
}
