import 'package:flutter/material.dart';

enum LetterType { vowels, consonants }

class LettersScreen extends StatefulWidget {
  final LetterType type;

  const LettersScreen({super.key, required this.type});

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen>
    with SingleTickerProviderStateMixin {
  final Map<String, String> vowels = {
    'ㅏ': 'a',
    'ㅑ': 'ya',
    'ㅓ': 'eo',
    'ㅕ': 'yeo',
    'ㅗ': 'o',
    'ㅛ': 'yo',
    'ㅜ': 'u',
    'ㅠ': 'yu',
    'ㅡ': 'eu',
    'ㅣ': 'i',
  };

  final Map<String, String> consonants = {
    'ㄱ': 'k/g',
    'ㄴ': 'n',
    'ㄷ': 't/d',
    'ㄹ': 'r/l',
    'ㅁ': 'm',
    'ㅂ': 'p/b',
    'ㅅ': 's',
    'ㅇ': 'ng',
    'ㅈ': 'ch/j',
    'ㅊ': 'ch',
    'ㅋ': 'k',
    'ㅌ': 't',
    'ㅍ': 'p',
    'ㅎ': 'h',
  };

  @override
  Widget build(BuildContext context) {
    final letters =
    widget.type == LetterType.vowels ? vowels : consonants;

    return Scaffold(
      backgroundColor: const Color(0xFFE6E3F3),
      appBar: AppBar(
        title: Text(widget.type == LetterType.vowels
            ? 'Гласные'
            : 'Согласные'),
        backgroundColor: const Color(0xFFE6E3F3),
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: letters.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
        ),
        itemBuilder: (context, index) {
          final letter = letters.keys.elementAt(index);
          final sound = letters[letter]!;

          return GestureDetector(
            onTap: () {
              // Здесь можно добавить действие при нажатии, если нужно
            },
            child: AnimatedScale(
              scale: 1,
              duration: const Duration(milliseconds: 200),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(letter,
                        style: const TextStyle(
                            fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(sound,
                        style: const TextStyle(
                            fontSize: 16, color: Colors.grey)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
