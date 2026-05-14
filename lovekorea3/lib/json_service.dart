import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'user_model.dart';

class JsonDB {
  static Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/users.json');
  }

  // Чтение всех пользователей
  static Future<List<User>> readUsers() async {
    try {
      final file = await _getFile();
      if (!(await file.exists())) {
        await file.writeAsString('[]');
      }
      final data = await file.readAsString();
      final List<dynamic> jsonList = json.decode(data);
      return jsonList.map((e) => User.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // Добавление нового пользователя
  static Future<bool> addUser(User user) async {
    final users = await readUsers();
    if (users.any((u) => u.email == user.email)) return false;

    users.add(user);
    final file = await _getFile();
    await file.writeAsString(json.encode(users.map((e) => e.toJson()).toList()));
    return true;
  }
}
