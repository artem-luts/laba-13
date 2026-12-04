import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../api_service.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      await api.register(
        _usernameController.text.trim(),
        _loginController.text.trim(),
        _passwordController.text,
      );
      _showMessage('Дані реєстрації надіслано!');
    } on DioException catch (e) {
      _showMessage('Помилка надсилання: ${e.message}');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Реєстрація'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              Image.asset(
                'assets/images/image.png',
                height: 130,
                width: 130,
              ),

              const SizedBox(height: 20),

              const Text(
                'Створення акаунту',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Ім'я користувача
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Ім’я користувача',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Введіть ім’я користувача';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Логін
              TextFormField(
                controller: _loginController,
                decoration: const InputDecoration(
                  labelText: 'Логін',
                  prefixIcon: Icon(Icons.account_circle),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Введіть логін';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Пароль
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Пароль',
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введіть пароль';
                  }

                  if (value.length < 7) {
                    return 'Пароль повинен містити мінімум 7 символів';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: _loading ? null : _register,
                child: _loading
                    ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text('Зареєструватися'),
              ),

              const SizedBox(height: 15),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Повернутися до авторизації',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}