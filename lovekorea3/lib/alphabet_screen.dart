import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
// ========== ДАННЫЕ АЛФАВИТА ====
class AlphabetData {
  static const List<Map<String, String>> vowels = [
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

  static const List<Map<String, String>> consonants = [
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

  static List<Map<String, String>> get allLetters => [...vowels, ...consonants];

  static List<Map<String, Object>> generateVowelQuestions(int count) {
    return _generateQuestions(vowels, count);
  }

  static List<Map<String, Object>> generateConsonantQuestions(int count) {
    return _generateQuestions(consonants, count);
  }

  static List<Map<String, Object>> generateAllQuestions(int count) {
    return _generateQuestions(allLetters, count);
  }

  static List<Map<String, Object>> _generateQuestions(
      List<Map<String, String>> letters, int count) {
    final random = Random();
    final questions = <Map<String, Object>>[];
    final usedIndices = <int>[];

    for (int i = 0; i < min(count, letters.length); i++) {
      int index;
      do {
        index = random.nextInt(letters.length);
      } while (usedIndices.contains(index));
      usedIndices.add(index);

      final wrongAnswers = <String>[];
      while (wrongAnswers.length < 3) {
        final wrongIndex = random.nextInt(letters.length);
        final pronunciation = letters[wrongIndex]['pronunciation']!;
        if (wrongIndex != index && !wrongAnswers.contains(pronunciation)) {
          wrongAnswers.add(pronunciation);
        }
      }

      final correctPronunciation = letters[index]['pronunciation']!;
      final allAnswers = [correctPronunciation, ...wrongAnswers]..shuffle(random);
      final correctIndex = allAnswers.indexOf(correctPronunciation);

      questions.add({
        'question': 'Как произносится эта буква?',
        'letter': letters[index]['letter']!,
        'answers': allAnswers,
        'correct': correctIndex,
      });
    }
    return questions;
  }
}

// ========== ГЛАВНЫЙ ЭКРАН АЛФАВИТА ==========
class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: _AlphabetAppBar(),
      body: SafeArea(child: _AlphabetBody()),
    );
  }
}

class _AlphabetAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AlphabetAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Корейский алфавит',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black)),
          Text('Хангыль', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.grey)),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: const BoxDecoration(
            color: Color(0xFF8680D5),
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: const Row(
            children: [
              Icon(Icons.star, color: Colors.white, size: 16),
              SizedBox(width: 4),
              Text('40 букв',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }
}

class _AlphabetBody extends StatelessWidget {
  const _AlphabetBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _TestBanner(),
        const Expanded(child: _StudySection()),
      ],
    );
  }
}

class _TestBanner extends StatelessWidget {
  const _TestBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF9D4EDD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Проверь свои знания',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 8),
          const Text('Пройти тесты по корейскому алфавиту',
              style: TextStyle(fontSize: 14, color: Colors.white70)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _TestButton(
                title: 'Гласные',
                icon: Icons.mic_rounded,
                count: AlphabetData.vowels.length,
                color: Colors.white,
                onTap: () {
                  final questions = AlphabetData.generateVowelQuestions(10);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TestScreen(
                        title: 'Тест по гласным',
                        questions: questions,
                      ),
                    ),
                  );
                },
              ),
              _TestButton(
                title: 'Согласные',
                icon: Icons.volume_up_rounded,
                count: AlphabetData.consonants.length,
                color: Colors.white,
                onTap: () {
                  final questions = AlphabetData.generateConsonantQuestions(10);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TestScreen(
                        title: 'Тест по согласным',
                        questions: questions,
                      ),
                    ),
                  );
                },
              ),
              _TestButton(
                title: 'Все буквы',
                icon: Icons.star_rounded,
                count: AlphabetData.vowels.length + AlphabetData.consonants.length,
                color: Colors.white,
                onTap: () {
                  final questions = AlphabetData.generateAllQuestions(15);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TestScreen(
                        title: 'Полный тест',
                        questions: questions,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StudySection extends StatelessWidget {
  const _StudySection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Изучение алфавита',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87)),
          const SizedBox(height: 16),
          Flexible(
            child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              children: [
                _StudyButton(
                  title: 'Гласные буквы',
                  subtitle: '${AlphabetData.vowels.length} букв',
                  icon: Icons.mic_rounded,
                  gradientColors: const [Color(0xFFE1A8FA), Color(0xFF937AEC)],
                ),
                const SizedBox(height: 16),
                _StudyButton(
                  title: 'Согласные буквы',
                  subtitle: '${AlphabetData.consonants.length} букв',
                  icon: Icons.volume_up_rounded,
                  gradientColors: const [Color(0xFF81A6F4), Color(0xFF47A7EA)],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TestButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final int count;
  final Color color;
  final VoidCallback onTap;

  const _TestButton({
    required this.title,
    required this.icon,
    required this.count,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
          Text('$count', style: TextStyle(fontSize: 11, color: color.withOpacity(0.8))),
        ],
      ),
    );
  }
}

class _StudyButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;

  const _StudyButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (title == 'Гласные буквы') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const VowelsScreen()));
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ConsonantsScreen()));
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: gradientColors.first.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              margin: const EdgeInsets.only(left: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title,
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ========== ЭКРАН ГЛАСНЫХ ==========
class VowelsScreen extends StatelessWidget {
  const VowelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: const _VowelsAppBar(),
      body: SafeArea(
        child: _VowelsBody(vowels: AlphabetData.vowels),
      ),
    );
  }
}

class _VowelsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _VowelsAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text('Гласные буквы',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.black)),
      centerTitle: true,
    );
  }
}

class _VowelsBody extends StatelessWidget {
  final List<Map<String, String>> vowels;
  const _VowelsBody({required this.vowels});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Всего гласных: ${vowels.length}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 4),
              const LinearProgressIndicator(
                value: 1.0,
                backgroundColor: Color(0xFFE0E0E0),
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF6B6B)),
              ),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              const crossAxisCount = 3;
              const spacing = 16.0;
              final totalSpacing = spacing * (crossAxisCount - 1);
              final availableWidth = constraints.maxWidth - totalSpacing - 32;
              final cardWidth = availableWidth / crossAxisCount;
              final cardHeight = cardWidth * 1.3;
              final aspectRatio = cardWidth / cardHeight;

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                  childAspectRatio: aspectRatio,
                ),
                itemCount: vowels.length,
                itemBuilder: (context, index) {
                  final vowel = vowels[index];
                  return _VowelCard(
                    letter: vowel['letter']!,
                    pronunciation: vowel['pronunciation']!,
                    color: Color(int.parse('0xFF${vowel['color']!.substring(1)}')),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VowelCard extends StatelessWidget {
  final String letter;
  final String pronunciation;
  final Color color;

  const _VowelCard({
    required this.letter,
    required this.pronunciation,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
        ],
        border: Border.all(color: color.withOpacity(0.2), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                letter,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(pronunciation,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
          const SizedBox(height: 2),
          const Text('гласная', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

// ========== ЭКРАН СОГЛАСНЫХ ==========
class ConsonantsScreen extends StatelessWidget {
  const ConsonantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: const _ConsonantsAppBar(),
      body: SafeArea(
        child: _ConsonantsBody(consonants: AlphabetData.consonants),
      ),
    );
  }
}

class _ConsonantsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ConsonantsAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text('Согласные буквы',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.black)),
      centerTitle: true,
    );
  }
}

class _ConsonantsBody extends StatelessWidget {
  final List<Map<String, String>> consonants;
  const _ConsonantsBody({required this.consonants});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Всего согласных: ${consonants.length}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 4),
              const LinearProgressIndicator(
                value: 1.0,
                backgroundColor: Color(0xFFE0E0E0),
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4ECDC4)),
              ),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              const crossAxisCount = 3;
              const spacing = 16.0;
              final totalSpacing = spacing * (crossAxisCount - 1);
              final availableWidth = constraints.maxWidth - totalSpacing - 32;
              final cardWidth = availableWidth / crossAxisCount;
              final cardHeight = cardWidth * 1.3;
              final aspectRatio = cardWidth / cardHeight;

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                  childAspectRatio: aspectRatio,
                ),
                itemCount: consonants.length,
                itemBuilder: (context, index) {
                  final consonant = consonants[index];
                  return _ConsonantCard(
                    letter: consonant['letter']!,
                    pronunciation: consonant['pronunciation']!,
                    color: Color(int.parse('0xFF${consonant['color']!.substring(1)}')),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ConsonantCard extends StatelessWidget {
  final String letter;
  final String pronunciation;
  final Color color;

  const _ConsonantCard({
    required this.letter,
    required this.pronunciation,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
        ],
        border: Border.all(color: color.withOpacity(0.2), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                letter,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            pronunciation,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          const Text('согласная', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

// ========== ЭКРАН ТЕСТА ==========
class TestScreen extends StatefulWidget {
  final List<Map<String, Object>> questions;
  final String title;

  const TestScreen({super.key, required this.questions, required this.title});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int currentQuestion = 0;
  int score = 0;
  bool answered = false;
  int? selectedAnswer;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void answerQuestion(int answerIndex) {
    if (answered) return;

    setState(() {
      answered = true;
      selectedAnswer = answerIndex;
      if (answerIndex == (widget.questions[currentQuestion]['correct'] as int)) {
        score++;
      }
    });

    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), () {
      if (currentQuestion < widget.questions.length - 1) {
        setState(() {
          currentQuestion++;
          answered = false;
          selectedAnswer = null;
        });
      } else {
        _showResults();
      }
    });
  }

  void _showResults() {
    final percentage = (score / widget.questions.length) * 100;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(24))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Тест завершен!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.grey[800])),
              const SizedBox(height: 20),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      if (percentage >= 70) Colors.green else Colors.orange,
                      if (percentage >= 70) Colors.lightGreen else Colors.deepOrange,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${score}/${widget.questions.length}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '${percentage.toStringAsFixed(0)}% правильных ответов',
                style: TextStyle(fontSize: 16, color: Colors.grey[700], fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Text(
                percentage >= 70
                    ? 'Отличный результат! 🎉'
                    : percentage >= 40
                    ? 'Хорошо! Продолжайте учиться!'
                    : 'Попробуйте еще раз!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text('Выйти', style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        setState(() {
                          currentQuestion = 0;
                          score = 0;
                          answered = false;
                          selectedAnswer = null;
                        });
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Повторить',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(widget.title, style: const TextStyle(color: Colors.black)),
        ),
        body: const Center(child: Text('Нет вопросов для теста')),
      );
    }

    final question = widget.questions[currentQuestion];
    final letter = question['letter'] as String;
    final answers = question['answers'] as List<String>;
    final correctIndex = question['correct'] as int;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black)),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$score/${widget.questions.length}',
              style: const TextStyle(
                color: Color(0xFF6C63FF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Вопрос ${currentQuestion + 1}/${widget.questions.length}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
                Text('Счёт: $score',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF6C63FF))),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (currentQuestion + 1) / widget.questions.length,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
            ),
            const SizedBox(height: 40),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.2), blurRadius: 20, spreadRadius: 2)
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      letter,
                      style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: Color(0xFF6C63FF)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text('Как произносится эта буква?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87)),
            const SizedBox(height: 40),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.8,
                ),
                itemCount: answers.length,
                itemBuilder: (context, index) {
                  final isCorrect = index == correctIndex;
                  final isSelected = selectedAnswer == index;
                  final showCorrect = answered && isCorrect;
                  final showWrong = answered && isSelected && !isCorrect;

                  return GestureDetector(
                    onTap: () => answerQuestion(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        color: showCorrect
                            ? Colors.green
                            : showWrong
                            ? Colors.red
                            : isSelected
                            ? const Color(0xFF6C63FF).withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: showCorrect
                              ? Colors.green
                              : showWrong
                              ? Colors.red
                              : isSelected
                              ? const Color(0xFF6C63FF)
                              : Colors.grey[300]!,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))
                        ],
                      ),
                      child: Center(
                        child: Text(
                          answers[index],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: showCorrect || showWrong ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (answered)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  selectedAnswer == correctIndex ? 'Правильно! ✅' : 'Неверно, попробуйте еще раз ❌',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: selectedAnswer == correctIndex ? Colors.green : Colors.red,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}