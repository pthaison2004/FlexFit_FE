import 'package:flutter/material.dart';
import 'di/injection.dart';
import 'routes/app_routes.dart';

void main() {
  // Đảm bảo các dịch vụ hệ thống được khởi tạo
  WidgetsFlutterBinding.ensureInitialized();
  
  // Chạy setup Dependency Injection
  setupLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter C# Connect',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
