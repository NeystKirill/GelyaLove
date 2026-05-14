import 'package:flutter/material.dart';
import "package:shared_preferences/shared_preferences.dart";
import 'admin_panel.dart'; // основная админка

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final _passwordController = TextEditingController();
  bool _isWrong = false;

  Future<void> _login() async {
    final prefs = await SharedPreferences.getInstance();
    // Сохраняем пароль, если ещё нет
    const defaultPassword = 'admin123';
    String? savedPassword = prefs.getString('admin_password');
    if (savedPassword == null) {
      await prefs.setString('admin_password', defaultPassword);
      savedPassword = defaultPassword;
    }

    if (_passwordController.text == savedPassword) {
      // успех
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminPanelPage()),
        );
      }
    } else {
      setState(() => _isWrong = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вход для администратора'),
        backgroundColor: const Color(0xFF1C258B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.admin_panel_settings, size: 80, color: Color(0xFF1C258B)),
            const SizedBox(height: 40),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Пароль администратора',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                errorText: _isWrong ? 'Неверный пароль' : null,
              ),
              onSubmitted: (_) => _login(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1C258B),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Войти'),
            ),
          ],
        ),
      ),
    );
  }
}