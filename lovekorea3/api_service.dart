import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // ⚠️ ЗАМЕНИТЕ НА IP ВАШЕГО КОМПЬЮТЕРА
  static const String baseUrl = 'http://192.168.43.71:5000/api';

  // Получение алфавита (с кэшированием)
  static Future<List<Map<String, dynamic>>> getAlphabet({String? type}) async {
    final url = type != null ? '$baseUrl/alphabet?type=$type' : '$baseUrl/alphabet';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = List<Map<String, dynamic>>.from(jsonDecode(response.body));
        // кэшируем
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('alphabet_cache', jsonEncode(data));
        return data;
      } else {
        throw Exception('Ошибка загрузки алфавита');
      }
    } catch (e) {
      // Если нет сети, берём из кэша
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString('alphabet_cache');
      if (cached != null) {
        return List<Map<String, dynamic>>.from(jsonDecode(cached));
      }
      throw Exception('Нет интернета и нет кэшированных данных');
    }
  }

  // Аналогично для чисел, слов, фраз...
  static Future<List<Map<String, dynamic>>> getNumbers({String? system}) async {
    final url = system != null ? '$baseUrl/numbers?system=$system' : '$baseUrl/numbers';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = List<Map<String, dynamic>>.from(jsonDecode(response.body));
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('numbers_cache', jsonEncode(data));
        return data;
      } else {
        throw Exception('Ошибка загрузки чисел');
      }
    } catch (e) {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString('numbers_cache');
      if (cached != null) return List<Map<String, dynamic>>.from(jsonDecode(cached));
      throw Exception('Нет данных');
    }
  }

// Добавьте getWords, getPhrases по аналогии
}