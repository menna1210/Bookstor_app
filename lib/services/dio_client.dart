import 'package:dio/dio.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  )..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print(' REQUEST: ${options.method} ${options.uri}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print(' RESPONSE [${response.statusCode}] ${response.requestOptions.uri}');
          handler.next(response);
        },
        onError: (error, handler) {
          print(' ERROR: ${error.message} — ${error.requestOptions.uri}');
          handler.next(error);
        },
      ),
    );
}
