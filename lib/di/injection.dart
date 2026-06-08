import 'package:get_it/get_it.dart';
import '../core/api_client.dart';

final locator = GetIt.instance;

void setupLocator() {
  // Đăng ký ApiClient dưới dạng Singleton
  locator.registerLazySingleton<ApiClient>(() => ApiClient());

  // Sau này bạn đăng ký thêm Repository và Bloc ở đây
  // ví dụ: locator.registerLazySingleton(() => AuthRepository(locator<ApiClient>()));
}
