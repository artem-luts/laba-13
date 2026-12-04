import 'package:dio/dio.dart';

/// Сервіс для надсилання даних форм на requestcatcher.com
class ApiService {

  static const String baseUrl = 'https://luts13laba.requestcatcher.com/';

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<void> _post(String path, Map<String, dynamic> data) async {
    await _dio.post(path, data: data);
  }

  Future<void> login(String login, String password) =>
      _post('/login', {'login': login, 'password': password});

  Future<void> register(String username, String login, String password) =>
      _post('/signup', {
        'username': username,
        'login': login,
        'password': password,
      });

  Future<void> recoverPassword(String email) =>
      _post('/reset', {'email': email});
}

final api = ApiService();