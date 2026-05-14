import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// Главный экран приложения
void main() {
  runApp(const KoreanNumbersApp());
}

class KoreanNumbersApp extends StatelessWidget {
  const KoreanNumbersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Корейские Числительные',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const StepKorean1Screen(),
    );
  }
}

// Класс для корейских числительных
class KoreanNumbersData {
  // Основные числа 1-10 (Исконные корейские)
  static const List<Map<String, String>> nativeBasic = [
    {'number': '1', 'korean': '하나', 'pronunciation': 'хана', 'meaning': '1'},
    {'number': '2', 'korean': '둘', 'pronunciation': 'туль', 'meaning': '2'},
    {'number': '3', 'korean': '셋', 'pronunciation': 'сэт', 'meaning': '3'},
    {'number': '4', 'korean': '넷', 'pronunciation': 'нэт', 'meaning': '4'},
    {'number': '5', 'korean': '다섯', 'pronunciation': 'тасот', 'meaning': '5'},
    {'number': '6', 'korean': '여섯', 'pronunciation': 'ёсот', 'meaning': '6'},
    {'number': '7', 'korean': '일곱', 'pronunciation': 'ильгоп', 'meaning': '7'},
    {'number': '8', 'korean': '여덟', 'pronunciation': 'ёдоль', 'meaning': '8'},
    {'number': '9', 'korean': '아홉', 'pronunciation': 'ахоп', 'meaning': '9'},
    {'number': '10', 'korean': '열', 'pronunciation': 'ёль', 'meaning': '10'},
  ];

  // Основные числа 1-10 (Сино-корейские)
  static const List<Map<String, String>> sinoBasic = [
    {'number': '1', 'korean': '일', 'pronunciation': 'иль', 'meaning': '1'},
    {'number': '2', 'korean': '이', 'pronunciation': 'и', 'meaning': '2'},
    {'number': '3', 'korean': '삼', 'pronunciation': 'сам', 'meaning': '3'},
    {'number': '4', 'korean': '사', 'pronunciation': 'са', 'meaning': '4'},
    {'number': '5', 'korean': '오', 'pronunciation': 'о', 'meaning': '5'},
    {'number': '6', 'korean': '육', 'pronunciation': 'юк', 'meaning': '6'},
    {'number': '7', 'korean': '칠', 'pronunciation': 'чиль', 'meaning': '7'},
    {'number': '8', 'korean': '팔', 'pronunciation': 'паль', 'meaning': '8'},
    {'number': '9', 'korean': '구', 'pronunciation': 'ку', 'meaning': '9'},
    {'number': '10', 'korean': '십', 'pronunciation': 'сип', 'meaning': '10'},
  ];

  // Десятки (Исконные)
  static const List<Map<String, String>> nativeTens = [
    {'number': '20', 'korean': '스물', 'pronunciation': 'сымуль', 'meaning': '20'},
    {'number': '30', 'korean': '서른', 'pronunciation': 'сорын', 'meaning': '30'},
    {'number': '40', 'korean': '마흔', 'pronunciation': 'махын', 'meaning': '40'},
    {'number': '50', 'korean': '쉰', 'pronunciation': 'швин', 'meaning': '50'},
    {'number': '60', 'korean': '예순', 'pronunciation': 'есун', 'meaning': '60'},
    {'number': '70', 'korean': '일흔', 'pronunciation': 'ирхын', 'meaning': '70'},
    {'number': '80', 'korean': '여든', 'pronunciation': 'ёдын', 'meaning': '80'},
    {'number': '90', 'korean': '아흔', 'pronunciation': 'ахын', 'meaning': '90'},
    {'number': '100', 'korean': '백', 'pronunciation': 'бэк', 'meaning': '100'},
  ];

  // Десятки (Сино-корейские)
  static const List<Map<String, String>> sinoTens = [
    {'number': '20', 'korean': '이십', 'pronunciation': 'исип', 'meaning': '20'},
    {'number': '30', 'korean': '삼십', 'pronunciation': 'самсип', 'meaning': '30'},
    {'number': '40', 'korean': '사십', 'pronunciation': 'сасип', 'meaning': '40'},
    {'number': '50', 'korean': '오십', 'pronunciation': 'осип', 'meaning': '50'},
    {'number': '60', 'korean': '육십', 'pronunciation': 'юксип', 'meaning': '60'},
    {'number': '70', 'korean': '칠십', 'pronunciation': 'чильсип', 'meaning': '70'},
    {'number': '80', 'korean': '팔십', 'pronunciation': 'пальсип', 'meaning': '80'},
    {'number': '90', 'korean': '구십', 'pronunciation': 'кусип', 'meaning': '90'},
    {'number': '100', 'korean': '백', 'pronunciation': 'бэк', 'meaning': '100'},
  ];

  // Генерация составных чисел 11-19, 21-29 и т.д.
  static List<Map<String, String>> generateCompositeNumbers(bool isNative) {
    final result = <Map<String, String>>[];

    // Десятки
    final tens = isNative
        ? ['열', '스물', '서른', '마흔', '쉰', '예순', '일흔', '여든', '아흔']
        : ['십', '이십', '삼십', '사십', '오십', '육십', '칠십', '팔십', '구십'];

    // Единицы
    final units = isNative
        ? ['하나', '둘', '셋', '넷', '다섯', '여섯', '일곱', '여덟', '아홉']
        : ['일', '이', '삼', '사', '오', '육', '칠', '팔', '구'];

    // Произношение десятков
    final tensPron = isNative
        ? ['ёль', 'сымуль', 'сорын', 'махын', 'швин', 'есун', 'ирхын', 'ёдын', 'ахын']
        : ['сип', 'исип', 'самсип', 'сасип', 'осип', 'юксип', 'чильсип', 'пальсип', 'кусип'];

    // Произношение единиц
    final unitsPron = isNative
        ? ['хана', 'туль', 'сэт', 'нэт', 'тасот', 'ёсот', 'ильгоп', 'ёдоль', 'ахоп']
        : ['иль', 'и', 'сам', 'са', 'о', 'юк', 'чиль', 'паль', 'ку'];

    for (int tenIndex = 0; tenIndex < tens.length; tenIndex++) {
      for (int unitIndex = 0; unitIndex < units.length; unitIndex++) {
        final number = (tenIndex + 1) * 10 + (unitIndex + 1);
        if (number > 100) break;

        result.add({
          'number': number.toString(),
          'korean': '${tens[tenIndex]}${units[unitIndex]}',
          'pronunciation': '${tensPron[tenIndex]}-${unitsPron[unitIndex]}',
          'meaning': number.toString(),
        });
      }
    }

    return result;
  }

  // Получить все числа для отображения
  static List<Map<String, String>> getAllNumbers(int tabIndex) {
    switch (tabIndex) {
      case 0: // Основные 1-10
        return List.from(nativeBasic);
      case 1: // Десятки
        return List.from(nativeTens);
      case 2: // Составные
        return generateCompositeNumbers(true);
      case 3: // Сино-корейские
        return [
          ...sinoBasic,
          ...sinoTens,
          ...generateCompositeNumbers(false),
        ];
      default:
        return [];
    }
  }

  // Генерация вопросов для теста
  static List<Map<String, dynamic>> generateTestQuestions(int count, int tabIndex) {
    final random = Random();
    final questions = <Map<String, dynamic>>[];
    final numbers = getAllNumbers(tabIndex);

    if (numbers.isEmpty) return questions;

    for (int i = 0; i < min(count, numbers.length); i++) {
      final index = random.nextInt(numbers.length);
      final number = numbers[index];

      // Создаем неправильные ответы (произношение)
      final wrongAnswers = <String>[];
      while (wrongAnswers.length < 3) {
        final wrongIndex = random.nextInt(numbers.length);
        if (wrongIndex != index && !wrongAnswers.contains(numbers[wrongIndex]['pronunciation'])) {
          wrongAnswers.add(numbers[wrongIndex]['pronunciation']!);
        }
      }

      final allAnswers = [number['pronunciation']!, ...wrongAnswers]..shuffle(random);
      final correctIndex = allAnswers.indexOf(number['pronunciation']!);

      questions.add({
        'question': 'Как произносится это число?',
        'number': number['number'],
        'korean': number['korean'],
        'answers': allAnswers,
        'correct': correctIndex,
        'meaning': number['meaning'],
      });
    }

    return questions;
  }
}

// Главный экран с корейскими числительными - ПОЛНОСТЬЮ ПЕРЕРАБОТАНО!
class StepKorean1Screen extends StatefulWidget {
  const StepKorean1Screen({super.key});

  @override
  State<StepKorean1Screen> createState() => _StepKorean1ScreenState();
}

class _StepKorean1ScreenState extends State<StepKorean1Screen> {
  int _selectedTab = 0;
  final List<String> _tabTitles = const [
    'Основные',
    'Десятки',
    'Составные',
    'Сино'
  ];

  final List<Color> _tabColors = const [
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFFFFD166),
    Color(0xFF6C63FF),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: Column(
          children: [
            // Заголовок с градиентом - МАКСИМАЛЬНО УМЕНЬШЕН!
            Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _tabColors[_selectedTab].withOpacity(0.9),
                    _tabColors[_selectedTab].withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Заголовок с кнопкой назад
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Числительные',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              _tabTitles[_selectedTab],
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: _showTestDialog,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white.withOpacity(0.3)),
                          ),
                          child: const Icon(
                            Icons.quiz_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Вкладки - УМЕНЬШЕНЫ
            Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Row(
                children: List.generate(_tabTitles.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTab = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: _selectedTab == index
                              ? _tabColors[index].withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(6),
                          border: _selectedTab == index
                              ? Border.all(color: _tabColors[index], width: 1)
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            _tabTitles[index],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: _selectedTab == index
                                  ? _tabColors[index]
                                  : Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Сетка чисел
            Expanded(
              child: _buildNumbersGrid(),
            ),

            // Кнопка быстрого теста - УМЕНЬШЕНА
            Container(
              margin: const EdgeInsets.all(8),
              child: Material(
                elevation: 3,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NumberTestScreen(
                          questions: KoreanNumbersData.generateTestQuestions(10, _selectedTab),
                          title: _tabTitles[_selectedTab],
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _tabColors[_selectedTab],
                          _tabColors[_selectedTab].withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Тест 10',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumbersGrid() {
    final numbers = KoreanNumbersData.getAllNumbers(_selectedTab);

    if (numbers.isEmpty) {
      return const Center(
        child: Text(
          'Нет данных',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
        childAspectRatio: 0.9,
      ),
      itemCount: numbers.length,
      itemBuilder: (context, index) {
        final number = numbers[index];
        final cardColor = _getColorForNumber(number['number']!);

        return NumberCard(
          number: number,
          cardColor: cardColor,
        );
      },
    );
  }

  Color _getColorForNumber(String numStr) {
    final number = int.tryParse(numStr);
    if (number == null) return _tabColors[_selectedTab];

    if (number <= 10) return const Color(0xFFFF6B6B);
    if (number <= 30) return const Color(0xFF4ECDC4);
    if (number <= 50) return const Color(0xFFFFD166);
    if (number <= 70) return const Color(0xFF06D6A0);
    return const Color(0xFF6C63FF);
  }

  void _showTestDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Тесты',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _TestOptionCard(
                  title: 'Быстрый',
                  icon: Icons.flash_on_rounded,
                  color: _tabColors[_selectedTab],
                  questionCount: 10,
                  tabIndex: _selectedTab,
                ),
                const SizedBox(height: 8),
                _TestOptionCard(
                  title: 'Средний',
                  icon: Icons.schedule_rounded,
                  color: _tabColors[_selectedTab],
                  questionCount: 15,
                  tabIndex: _selectedTab,
                ),
                const SizedBox(height: 8),
                _TestOptionCard(
                  title: 'Полный',
                  icon: Icons.all_inclusive_rounded,
                  color: _tabColors[_selectedTab],
                  questionCount: 20,
                  tabIndex: 4,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Карточка числа - МАКСИМАЛЬНО УМЕНЬШЕНА!
class NumberCard extends StatelessWidget {
  final Map<String, String> number;
  final Color cardColor;

  const NumberCard({
    super.key,
    required this.number,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: cardColor.withOpacity(0.3), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Число
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  number['number']!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: cardColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 2),

            // Корейское написание
            Text(
              number['korean']!,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: cardColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 1),

            // Произношение
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                number['pronunciation']!,
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: cardColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            const SizedBox(height: 1),

            // Перевод
            Text(
              number['meaning']!,
              style: const TextStyle(
                fontSize: 8,
                color: Colors.grey,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 1),

            // Кнопка прослушивания
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(number['pronunciation']!),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: Icon(
                  Icons.volume_up_rounded,
                  color: cardColor,
                  size: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Карточка варианта теста - УПРОЩЕНА!
class _TestOptionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final int questionCount;
  final int tabIndex;

  const _TestOptionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.questionCount,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          if (context.mounted) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NumberTestScreen(
                  questions: KoreanNumbersData.generateTestQuestions(
                    questionCount,
                    tabIndex == 4 ? 0 : tabIndex,
                  ),
                  title: title,
                ),
              ),
            );
          }
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$questionCount',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Экран теста - УПРОЩЕН!
class NumberTestScreen extends StatefulWidget {
  final List<Map<String, dynamic>> questions;
  final String title;

  const NumberTestScreen({
    super.key,
    required this.questions,
    required this.title,
  });

  @override
  State<NumberTestScreen> createState() => _NumberTestScreenState();
}

class _NumberTestScreenState extends State<NumberTestScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedAnswer;
  final List<bool> _answersHistory = [];

  void _answerQuestion(int answerIndex) {
    if (_answered) return;

    setState(() {
      _answered = true;
      _selectedAnswer = answerIndex;

      final isCorrect = answerIndex == widget.questions[_currentQuestion]['correct'];
      _answersHistory.add(isCorrect);

      if (isCorrect) {
        _score++;
      }
    });

    Timer(const Duration(seconds: 1), () {
      if (mounted) {
        if (_currentQuestion < widget.questions.length - 1) {
          setState(() {
            _currentQuestion++;
            _answered = false;
            _selectedAnswer = null;
          });
        } else {
          _showResults();
        }
      }
    });
  }

  void _showResults() {
    final percentage = (_score / widget.questions.length) * 100;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: percentage >= 70 ? Colors.green : Colors.orange,
                    ),
                    child: Center(
                      child: Text(
                        '$_score/${widget.questions.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    percentage >= 70 ? 'Хорошо!' : 'Попробуйте еще!',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: const Text('Выйти'),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            setState(() {
                              _currentQuestion = 0;
                              _score = 0;
                              _answered = false;
                              _selectedAnswer = null;
                              _answersHistory.clear();
                            });
                          },
                          child: const Text('Повторить'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[_currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Прогресс
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / widget.questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
            ),
            const SizedBox(height: 4),
            Text('${_currentQuestion + 1}/${widget.questions.length}'),

            const SizedBox(height: 12),

            // Вопрос
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    question['question'],
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        question['number'],
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF6C63FF)),
                      ),
                    ),
                  ),
                  Text(
                    question['korean'],
                    style: const TextStyle(fontSize: 14, color: Color(0xFF9D4EDD)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Ответы
            Expanded(
              child: ListView.builder(
                itemCount: question['answers'].length,
                itemBuilder: (context, index) {
                  final isCorrect = index == question['correct'];
                  final isSelected = _selectedAnswer == index;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: ListTile(
                      onTap: () => _answerQuestion(index),
                      tileColor: _answered
                          ? (isCorrect ? Colors.green[100] : (isSelected ? Colors.red[100] : null))
                          : (isSelected ? Colors.blue[50] : null),
                      leading: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.grey[200],
                        child: Text(
                          String.fromCharCode(65 + index),
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                      title: Text(
                        question['answers'][index],
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}