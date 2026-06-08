import 'package:dio/dio.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        // Thay bằng IP máy tính của bạn nếu chạy máy ảo Android (thường là 10.0.2.2)
        // Hoặc localhost nếu chạy trên Windows/Chrome.
        baseUrl: 'http://10.0.2.2:5001/api/', 
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Bạn có thể thêm Interceptors để debug hoặc tự động đính kèm Token ở đây
    _dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  }

  Dio get dio => _dio;
}
