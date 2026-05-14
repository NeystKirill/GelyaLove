import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// ---------- Репозиторий для работы с данными ----------
class AlphabetRepository {
  static const String _vowelsKey = 'custom_vowels';
  static const String _consonantsKey = 'custom_consonants';

  static const List<Map<String, String>> defaultVowels = [
    {'letter': 'ㅏ', 'pronunciation': 'а', 'color': '#FFB6C1'},
    {'letter': 'ㅑ', 'pronunciation': 'я', 'color': '#FFC8DD'},
    {'letter': 'ㅓ', 'pronunciation': 'о', 'color': '#FFB6C1'},
    {'letter': 'ㅕ', 'pronunciation': 'ё', 'color': '#FFC8DD'},
    {'letter': 'ㅗ', 'pronunciation': 'о', 'color': '#FFB6C1'},
    {'letter': 'ㅛ', 'pronunciation': 'ё', 'color': '#FFC8DD'},
    {'letter': 'ㅜ', 'pronunciation': 'у', 'color': '#FFB6C1'},
    {'letter': 'ㅠ', 'pronunciation': 'ю', 'color': '#FFC8DD'},
    {'letter': 'ㅡ', 'pronunciation': 'ы', 'color': '#FFB6C1'},
    {'letter': 'ㅣ', 'pronunciation': 'и', 'color': '#FFC8DD'},
    {'letter': 'ㅐ', 'pronunciation': 'э', 'color': '#FFB6C1'},
    {'letter': 'ㅒ', 'pronunciation': 'йэ', 'color': '#FFC8DD'},
    {'letter': 'ㅔ', 'pronunciation': 'е', 'color': '#FFB6C1'},
    {'letter': 'ㅖ', 'pronunciation': 'йе', 'color': '#FFC8DD'},
    {'letter': 'ㅘ', 'pronunciation': 'ва', 'color': '#FFB6C1'},
    {'letter': 'ㅙ', 'pronunciation': 'вэ', 'color': '#FFC8DD'},
    {'letter': 'ㅚ', 'pronunciation': 'ве', 'color': '#FFB6C1'},
    {'letter': 'ㅝ', 'pronunciation': 'во', 'color': '#FFC8DD'},
    {'letter': 'ㅞ', 'pronunciation': 'ве', 'color': '#FFC8DD'},
    {'letter': 'ㅟ', 'pronunciation': 'ви', 'color': '#FFC8DD'},
    {'letter': 'ㅢ', 'pronunciation': 'ый', 'color': '#FFB6C1'},
  ];

  static const List<Map<String, String>> defaultConsonants = [
    {'letter': 'ㄱ', 'pronunciation': 'к/г', 'color': '#A7C7E7'},
    {'letter': 'ㄴ', 'pronunciation': 'н', 'color': '#B5EAD7'},
    {'letter': 'ㄷ', 'pronunciation': 'т/д', 'color': '#A7C7E7'},
    {'letter': 'ㄹ', 'pronunciation': 'р/л', 'color': '#B5EAD7'},
    {'letter': 'ㅁ', 'pronunciation': 'м', 'color': '#A7C7E7'},
    {'letter': 'ㅂ', 'pronunciation': 'п/б', 'color': '#B5EAD7'},
    {'letter': 'ㅅ', 'pronunciation': 'с', 'color': '#A7C7E7'},
    {'letter': 'ㅇ', 'pronunciation': 'н', 'color': '#B5EAD7'},
    {'letter': 'ㅈ', 'pronunciation': 'ч/дж', 'color': '#A7C7E7'},
    {'letter': 'ㅊ', 'pronunciation': 'чх', 'color': '#B5EAD7'},
    {'letter': 'ㅋ', 'pronunciation': 'кх', 'color': '#A7C7E7'},
    {'letter': 'ㅌ', 'pronunciation': 'тх', 'color': '#A7C7E7'},
    {'letter': 'ㅍ', 'pronunciation': 'пх', 'color': '#A7C7E7'},
    {'letter': 'ㅎ', 'pronunciation': 'х', 'color': '#B5EAD7'},
    {'letter': 'ㄲ', 'pronunciation': 'кк', 'color': '#A7C7E7'},
    {'letter': 'ㄸ', 'pronunciation': 'тт', 'color': '#B5EAD7'},
    {'letter': 'ㅃ', 'pronunciation': 'пп', 'color': '#A7C7E7'},
    {'letter': 'ㅆ', 'pronunciation': 'сс', 'color': '#B5EAD7'},
    {'letter': 'ㅉ', 'pronunciation': 'чч', 'color': '#A7C7E7'},
  ];

  static Future<List<Map<String, String>>> loadVowels() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_vowelsKey);
    if (data != null) {
      final List<dynamic> list = jsonDecode(data);
      return list.map((e) => Map<String, String>.from(e)).toList();
    }
    return List.from(defaultVowels);
  }

  static Future<void> saveVowels(List<Map<String, String>> vowels) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_vowelsKey, jsonEncode(vowels));
  }

  static Future<List<Map<String, String>>> loadConsonants() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_consonantsKey);
    if (data != null) {
      final List<dynamic> list = jsonDecode(data);
      return list.map((e) => Map<String, String>.from(e)).toList();
    }
    return List.from(defaultConsonants);
  }

  static Future<void> saveConsonants(List<Map<String, String>> consonants) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_consonantsKey, jsonEncode(consonants));
  }
}

// ========== ОСНОВНАЯ АДМИН-ПАНЕЛЬ ==========
class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});

  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, String>> vowels = [];
  List<Map<String, String>> consonants = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    vowels = await AlphabetRepository.loadVowels();
    consonants = await AlphabetRepository.loadConsonants();
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _saveVowels() async {
    await AlphabetRepository.saveVowels(vowels);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Гласные сохранены')),
      );
    }
  }

  Future<void> _saveConsonants() async {
    await AlphabetRepository.saveConsonants(consonants);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Согласные сохранены')),
      );
    }
  }

  void _editVowel(int index) async {
    final edited = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _EditLetterDialog(letter: vowels[index]),
    );
    if (edited != null && mounted) {
      setState(() {
        vowels[index] = edited;
      });
      _saveVowels();
    }
  }

  void _addVowel() async {
    final newLetter = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const _EditLetterDialog(),
    );
    if (newLetter != null && mounted) {
      setState(() {
        vowels.add(newLetter);
      });
      _saveVowels();
    }
  }

  void _deleteVowel(int index) {
    setState(() {
      vowels.removeAt(index);
    });
    _saveVowels();
  }

  void _editConsonant(int index) async {
    final edited = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _EditLetterDialog(letter: consonants[index]),
    );
    if (edited != null && mounted) {
      setState(() {
        consonants[index] = edited;
      });
      _saveConsonants();
    }
  }

  void _addConsonant() async {
    final newLetter = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const _EditLetterDialog(),
    );
    if (newLetter != null && mounted) {
      setState(() {
        consonants.add(newLetter);
      });
      _saveConsonants();
    }
  }

  void _deleteConsonant(int index) {
    setState(() {
      consonants.removeAt(index);
    });
    _saveConsonants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Админ-панель (редактор алфавита)'),
        backgroundColor: const Color(0xFF1C258B),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Гласные', icon: Icon(Icons.mic)),
            Tab(text: 'Согласные', icon: Icon(Icons.volume_up)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.lock_reset),
            onPressed: _showChangePasswordDialog,
            tooltip: 'Сменить пароль',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
        controller: _tabController,
        children: [
          _LettersTab(
            letters: vowels,
            onEdit: _editVowel,
            onAdd: _addVowel,
            onDelete: _deleteVowel,
          ),
          _LettersTab(
            letters: consonants,
            onEdit: _editConsonant,
            onAdd: _addConsonant,
            onDelete: _deleteConsonant,
          ),
        ],
      ),
    );
  }

  Future<void> _showChangePasswordDialog() async {
    final currentPassController = TextEditingController();
    final newPassController = TextEditingController();
    final confirmController = TextEditingController();
    final prefs = await SharedPreferences.getInstance();
    final savedPassword = prefs.getString('admin_password') ?? 'admin123';

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Смена пароля'),
        content: SingleChildScrollView( // ⬅️ ДОБАВЛЕНО
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Текущий пароль',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: newPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Новый пароль',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: confirmController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Подтвердите пароль',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (currentPassController.text != savedPassword) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Неверный текущий пароль')),
                  );
                }
                return;
              }
              if (newPassController.text.isEmpty || newPassController.text != confirmController.text) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Пароли не совпадают или пустые')),
                  );
                }
                return;
              }
              await prefs.setString('admin_password', newPassController.text);
              if (mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Пароль изменён')),
                );
              }
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    currentPassController.dispose();
    newPassController.dispose();
    confirmController.dispose();
  }
}

// Вкладка со списком букв - ИСПРАВЛЕНО!
class _LettersTab extends StatelessWidget {
  final List<Map<String, String>> letters;
  final Function(int) onEdit;
  final VoidCallback onAdd;
  final Function(int) onDelete;

  const _LettersTab({
    required this.letters,
    required this.onEdit,
    required this.onAdd,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton.small(
                onPressed: onAdd,
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: letters.length,
            itemBuilder: (context, index) {
              final l = letters[index];
              final String colorHex = l['color'] ?? '#FFB6C1';
              Color cardColor;
              try {
                cardColor = Color(int.parse('0xFF${colorHex.substring(1)}'));
              } catch (e) {
                cardColor = Colors.grey;
              }
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: cardColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        l['letter'] ?? '?',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: cardColor,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    '${l['letter'] ?? '?'} – ${l['pronunciation'] ?? '?'}',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text('Цвет: $colorHex'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => onEdit(index),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20),
                        onPressed: () => onDelete(index),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Диалог редактирования/добавления буквы - ИСПРАВЛЕНО!
class _EditLetterDialog extends StatefulWidget {
  final Map<String, String>? letter;
  const _EditLetterDialog({this.letter});

  @override
  State<_EditLetterDialog> createState() => __EditLetterDialogState();
}

class __EditLetterDialogState extends State<_EditLetterDialog> {
  late final TextEditingController _letterController;
  late final TextEditingController _pronunciationController;
  late final TextEditingController _colorController;

  @override
  void initState() {
    super.initState();
    _letterController = TextEditingController(text: widget.letter?['letter'] ?? '');
    _pronunciationController = TextEditingController(text: widget.letter?['pronunciation'] ?? '');
    _colorController = TextEditingController(text: widget.letter?['color'] ?? '#FFB6C1');
  }

  @override
  void dispose() {
    _letterController.dispose();
    _pronunciationController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.letter == null ? 'Добавить букву' : 'Редактировать'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _letterController,
              decoration: const InputDecoration(
                labelText: 'Буква (ㅏ)',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pronunciationController,
              decoration: const InputDecoration(
                labelText: 'Произношение (а)',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _colorController,
              decoration: const InputDecoration(
                labelText: 'Цвет (#FFB6C1)',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        ElevatedButton(
          onPressed: () {
            final String letter = _letterController.text.trim();
            final String pronunciation = _pronunciationController.text.trim();
            final String color = _colorController.text.trim();

            if (letter.isEmpty || pronunciation.isEmpty || color.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Заполните все поля')),
              );
              return;
            }

            if (!color.startsWith('#') || color.length != 7) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Цвет должен быть в формате #RRGGBB')),
              );
              return;
            }

            Navigator.pop(context, {
              'letter': letter,
              'pronunciation': pronunciation,
              'color': color,
            });
          },
          child: const Text('Сохранить'),
        ),
      ],
    );
  }
}