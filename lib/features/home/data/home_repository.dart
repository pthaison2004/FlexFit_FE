import '../../../core/api_client.dart';

class HomeRepository {
  final ApiClient _apiClient;

  HomeRepository(this._apiClient);

  // Hàm call tới API của C#
  Future<String> fetchWelcomeMessage() async {
    try {
      final response = await _apiClient.dio.get('home/welcome'); // Đường dẫn: /api/home/welcome
      if (response.statusCode == 200) {
        // Giả sử C# trả về chuỗi JSON hoặc text trực tiếp
        return response.data['message'] ?? "No message";
      }
      return "Lỗi kết nối server";
    } catch (e) {
      return "Đã xảy ra lỗi: $e";
    }
  }
}
