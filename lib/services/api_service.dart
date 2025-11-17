import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print("Request: ${options.method} ${options.path}");
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print("Response: ${response.statusCode} ${response.requestOptions.path}");
        return handler.next(response);
      },
      onError: (DioError e, handler) {
        print("Error: ${e.message}");
        return handler.next(e);
      },
    ));
  }

  Future<Map<String, dynamic>> fetchBooks(String query) async {
    final url = 'http://openlibrary.org/search.json?q=$query';
    final response = await _dio.get(url);
    return response.data;
  }
}
