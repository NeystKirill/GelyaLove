import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  bool _agreeTerms = false;

  // 🔗 Ваш ngrok сервер
  final String _registerUrl = "https://isocheimic-unchapped-williams.ngrok-free.dev/register";

  @override
  void initState() {
    super.initState();
    _checkServerConnection();
  }

  Future<void> _checkServerConnection() async {
    print('🔍 Проверяем доступность сервера...');

    final testUrls = [
      "https://isocheimic-unchapped-williams.ngrok-free.dev",
      "https://isocheimic-unchapped-williams.ngrok-free.dev/register",
      "https://isocheimic-unchapped-williams.ngrok-free.dev/api/register",
    ];

    for (final url in testUrls) {
      try {
        final response = await http.get(
          Uri.parse(url),
          headers: {'ngrok-skip-browser-warning': 'true'},
        ).timeout(const Duration(seconds: 10));

        print('📡 $url → Статус: ${response.statusCode}');

        if (response.statusCode == 200 && !response.body.contains('<!DOCTYPE')) {
          print('✅ Возможно рабочий URL: $url');
        }
      } catch (e) {
        print('❌ $url → Ошибка: $e');
      }
    }
  }

  Future<void> _testBackendConnection() async {
    print('🎯 Тестируем подключение к бэкенду...');

    // Тестовые данные
    final testData = {
      'username': 'testuser',
      'phone': '+77771234567',
      'email': 'test@example.com',
      'password': 'test123'
    };

    try {
      final response = await http.post(
        Uri.parse(_registerUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: json.encode(testData),
      ).timeout(const Duration(seconds: 15));

      print('🎯 Тестовый запрос статус: ${response.statusCode}');

      if (response.statusCode != 404 && !response.body.contains('ngrok-error-code')) {
        print('✅ Бэкенд отвечает!');
      } else {
        print('❌ Проблема с бэкендом или endpoint не существует');
      }
    } catch (e) {
      print('❌ Тестовый запрос не удался: $e');
    }
  }

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate() || !_agreeTerms) {
      if (!_agreeTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Согласитесь с условиями')),
        );
      }
      return;
    }

    setState(() => _isLoading = true);

    try {
      final body = json.encode({
        'username': nameController.text.trim(),
        'phone': phoneController.text.trim(),
        'email': emailController.text.trim(),
        'password': passwordController.text,
      });

      print('🔄 Отправка запроса на: $_registerUrl');
      print('📦 Данные: $body');

      final response = await http.post(
        Uri.parse(_registerUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'FlutterApp/1.0',
          'ngrok-skip-browser-warning': 'true',
        },
        body: body,
      ).timeout(const Duration(seconds: 30));

      print('✅ Ответ сервера: ${response.statusCode}');

      // Проверяем ngrok ошибки
      final ngrokError = response.headers['ngrok-error-code'];
      if (ngrokError != null) {
        throw Exception('Ngrok ошибка: $ngrokError - Сервер недоступен');
      }

      // Проверяем, что ответ JSON, а не HTML
      if (response.body.trim().startsWith('<!DOCTYPE') ||
          response.body.trim().startsWith('<html') ||
          response.body.contains('ngrok-error-code')) {
        throw FormatException('Сервер не доступен. Проверьте что бэкенд запущен.');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        final resp = json.decode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(resp['message'] ?? 'Регистрация успешна!'),
            backgroundColor: Colors.green,
          ),
        );
        await Future.delayed(const Duration(seconds: 1));
        Navigator.pushNamed(context, '/courses', arguments: nameController.text);
      } else {
        _handleErrorResponse(response);
      }
    } on FormatException catch (e) {
      print('❌ Ошибка формата: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Сервер не доступен. Убедитесь что бэкенд запущен.'),
          backgroundColor: Colors.red,
        ),
      );
    } on http.ClientException catch (e) {
      print('❌ Ошибка подключения: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ошибка подключения к серверу'),
          backgroundColor: Colors.red,
        ),
      );
    } on TimeoutException catch (e) {
      print('❌ Таймаут: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Сервер не отвежает. Попробуйте позже'),
          backgroundColor: Colors.orange,
        ),
      );
    } catch (e) {
      print('❌ Неизвестная ошибка: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ошибка: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _handleErrorResponse(http.Response response) {
    String errorMessage = 'Ошибка ${response.statusCode}';

    // Проверяем ngrok ошибки
    final ngrokError = response.headers['ngrok-error-code'];
    if (ngrokError != null) {
      errorMessage = 'Ошибка сервера: Ngrok не может подключиться к бэкенду';
    }
    // Проверяем, это HTML или JSON
    else if (response.body.trim().startsWith('<!DOCTYPE') ||
        response.body.trim().startsWith('<html')) {
      errorMessage = 'Сервер не доступен. Запустите бэкенд и перезапустите ngrok';
    } else {
      try {
        final data = json.decode(response.body);
        errorMessage = data['message'] ?? data['error'] ?? errorMessage;

        if (data.containsKey('errors')) {
          final errors = data['errors'];
          if (errors is Map) {
            final errorDetails = errors.entries.map((e) => '${e.key}: ${e.value}').join(', ');
            errorMessage += '. Детали: $errorDetails';
          }
        }
      } catch (e) {
        print('Не удалось распарсить ошибку: $e');
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(errorMessage),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                Center(
                  child: Text(
                    'Создать аккаунт',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple[700],
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                _buildTextField(
                  controller: nameController,
                  hint: 'Ваше имя',
                  icon: Icons.person,
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Введите имя' : null,
                ),
                const SizedBox(height: 15),

                // Добавлено поле для номера телефона
                _buildTextField(
                  controller: phoneController,
                  hint: 'Номер телефона',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Введите номер телефона' : null,
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: emailController,
                  hint: 'Email',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Введите email';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Введите корректный email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: passwordController,
                  hint: 'Пароль',
                  icon: Icons.lock,
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                  validator: (value) => value != null && value.length < 4
                      ? 'Минимум 4 символа'
                      : null,
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: confirmPasswordController,
                  hint: 'Подтвердите пароль',
                  icon: Icons.lock_outline,
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () => setState(() =>
                    _obscureConfirmPassword = !_obscureConfirmPassword),
                  ),
                  validator: (value) => value != passwordController.text
                      ? 'Пароли не совпадают'
                      : null,
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Checkbox(
                      value: _agreeTerms,
                      onChanged: (val) =>
                          setState(() => _agreeTerms = val!),
                      activeColor: Colors.deepPurple,
                    ),
                    const Expanded(
                      child: Text(
                        'Я согласен с условиями использования и политикой конфиденциальности',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: _isLoading ? null : _registerUser,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      'Создать аккаунт',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // БЕЛЫЙ шрифт
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: const Text(
                      'Уже есть аккаунт? Войти',
                      style: TextStyle(color: Colors.deepPurple),
                    ),
                  ),
                ),

                // Кнопки для тестирования (можно удалить после отладки)
                if (kDebugMode)
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Center(
                      child: Column(
                        children: [
                          TextButton(
                            onPressed: _checkServerConnection,
                            child: const Text(
                              'Тест сервера',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                          TextButton(
                            onPressed: _testBackendConnection,
                            child: const Text(
                              'Тест бэкенда',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    IconData? icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon) : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
          const BorderSide(color: Colors.deepPurple, width: 1.5),
        ),
      ),
      validator: validator,
    );
  }
}