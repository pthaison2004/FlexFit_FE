import 'package:flutter/material.dart';
import '../../../core/api_client.dart';
import '../../../di/injection.dart';
import '../data/home_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _backendData = "Đang đợi dữ liệu từ C#...";
  final _homeRepository = HomeRepository(locator<ApiClient>());

  void _getDataFromBackend() async {
    setState(() => _backendData = "Đang tải...");
    final result = await _homeRepository.fetchWelcomeMessage();
    setState(() => _backendData = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter x C# Backend')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          key: const ValueKey('content'),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _backendData,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _getDataFromBackend,
                child: const Text('Connect to C# BE'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
