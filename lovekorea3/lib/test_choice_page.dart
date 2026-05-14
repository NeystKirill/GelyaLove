import 'package:flutter/material.dart';

class TestChoicePage extends StatefulWidget {
  @override
  State<TestChoicePage> createState() => _TestChoicePageState();
}

class _TestChoicePageState extends State<TestChoicePage>
    with SingleTickerProviderStateMixin {
  int? selected;
  int currentQuestionIndex = 0;
  bool showResult = false;
  bool isCorrect = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  // ПОЛНЫЙ КОРЕЙСКИЙ АЛФАВИТ - 40 БУКВ
  final List<Map<String, dynamic>> _testData = [
    // === ГЛАСНЫЕ (21 буква) ===
    {
      'question': 'Выберите правильное написание буквы "А"',
      'correctAnswer': 0,
      'options': ['ㅏ', 'ㅓ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Я"',
      'correctAnswer': 0,
      'options': ['ㅑ', 'ㅕ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "О"',
      'correctAnswer': 0,
      'options': ['ㅓ', 'ㅏ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Ё"',
      'correctAnswer': 0,
      'options': ['ㅕ', 'ㅑ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "О" (губы вперед)',
      'correctAnswer': 0,
      'options': ['ㅗ', 'ㅜ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Ё" (йо)',
      'correctAnswer': 0,
      'options': ['ㅛ', 'ㅠ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "У"',
      'correctAnswer': 0,
      'options': ['ㅜ', 'ㅗ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Ю"',
      'correctAnswer': 0,
      'options': ['ㅠ', 'ㅛ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Ы"',
      'correctAnswer': 0,
      'options': ['ㅡ', 'ㅣ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "И"',
      'correctAnswer': 0,
      'options': ['ㅣ', 'ㅡ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Э"',
      'correctAnswer': 0,
      'options': ['ㅐ', 'ㅔ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Е" (йэ)',
      'correctAnswer': 0,
      'options': ['ㅒ', 'ㅖ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Э" (мягкое)',
      'correctAnswer': 0,
      'options': ['ㅔ', 'ㅐ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "Е"',
      'correctAnswer': 0,
      'options': ['ㅖ', 'ㅒ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УА"',
      'correctAnswer': 0,
      'options': ['ㅘ', 'ㅝ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УЭ"',
      'correctAnswer': 0,
      'options': ['ㅙ', 'ㅞ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УЭ" (из О)',
      'correctAnswer': 0,
      'options': ['ㅚ', 'ㅟ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УО"',
      'correctAnswer': 0,
      'options': ['ㅝ', 'ㅘ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УЭ" (из У)',
      'correctAnswer': 0,
      'options': ['ㅞ', 'ㅙ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "УИ"',
      'correctAnswer': 0,
      'options': ['ㅟ', 'ㅚ'],
      'type': 'vowel'
    },
    {
      'question': 'Выберите правильное написание буквы "ЫИ"',
      'correctAnswer': 0,
      'options': ['ㅢ', 'ㅟ'],
      'type': 'vowel'
    },

    // === ОСНОВНЫЕ СОГЛАСНЫЕ (14 букв) ===
    {
      'question': 'Выберите правильное написание буквы "К"',
      'correctAnswer': 0,
      'options': ['ㄱ', 'ㄷ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Н"',
      'correctAnswer': 0,
      'options': ['ㄴ', 'ㅁ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Т"',
      'correctAnswer': 0,
      'options': ['ㄷ', 'ㄱ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Р/Л"',
      'correctAnswer': 0,
      'options': ['ㄹ', 'ㅎ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "М"',
      'correctAnswer': 0,
      'options': ['ㅁ', 'ㄴ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "П"',
      'correctAnswer': 0,
      'options': ['ㅂ', 'ㅈ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "С"',
      'correctAnswer': 0,
      'options': ['ㅅ', 'ㅊ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Н" (в конце слога)',
      'correctAnswer': 0,
      'options': ['ㅇ', 'ㅁ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Ч"',
      'correctAnswer': 0,
      'options': ['ㅈ', 'ㅊ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Ч" (с придыханием)',
      'correctAnswer': 0,
      'options': ['ㅊ', 'ㅈ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "К" (с придыханием)',
      'correctAnswer': 0,
      'options': ['ㅋ', 'ㄱ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Т" (с придыханием)',
      'correctAnswer': 0,
      'options': ['ㅌ', 'ㄷ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "П" (с придыханием)',
      'correctAnswer': 0,
      'options': ['ㅍ', 'ㅂ'],
      'type': 'consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "Х"',
      'correctAnswer': 0,
      'options': ['ㅎ', 'ㄹ'],
      'type': 'consonant'
    },

    // === ДВОЙНЫЕ СОГЛАСНЫЕ (5 букв) ===
    {
      'question': 'Выберите правильное написание буквы "КК"',
      'correctAnswer': 0,
      'options': ['ㄲ', 'ㄱ'],
      'type': 'double_consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "ТТ"',
      'correctAnswer': 0,
      'options': ['ㄸ', 'ㄷ'],
      'type': 'double_consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "ПП"',
      'correctAnswer': 0,
      'options': ['ㅃ', 'ㅂ'],
      'type': 'double_consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "СС"',
      'correctAnswer': 0,
      'options': ['ㅆ', 'ㅅ'],
      'type': 'double_consonant'
    },
    {
      'question': 'Выберите правильное написание буквы "ЧЧ"',
      'correctAnswer': 0,
      'options': ['ㅉ', 'ㅈ'],
      'type': 'double_consonant'
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _checkAnswer() {
    final correctAnswer = _testData[currentQuestionIndex]['correctAnswer'];
    final userCorrect = selected == correctAnswer;

    setState(() {
      showResult = true;
      isCorrect = userCorrect;
    });

    _animationController.forward(from: 0.0);

    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        _nextQuestion();
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      showResult = false;
      selected = null;
      if (currentQuestionIndex < _testData.length - 1) {
        currentQuestionIndex++;
      } else {
        _showCompletionDialog();
      }
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Поздравляем! 🎉',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B55D2),
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.celebration,
              color: Colors.amber,
              size: 60,
            ),
            SizedBox(height: 16),
            Text(
              'Вы успешно изучили ВЕСЬ корейский алфавит!\n\n'
                  '📊 Результат:\n'
                  '• Гласные: 21 буква ✅\n'
                  '• Согласные: 14 букв ✅\n'
                  '• Двойные согласные: 5 букв ✅\n'
                  '• Всего: 40 букв 🎯',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Center(
            child: SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4B55D2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Завершить',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double get _progressValue {
    return (currentQuestionIndex + 1) / _testData.length;
  }

  String get _progressText {
    return '${currentQuestionIndex + 1}/${_testData.length}';
  }

  @override
  Widget build(BuildContext context) {
    final currentData = _testData[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Color(0xFFF8F8FA),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Тесты',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _progressText,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 4),
                  Container(
                    width: 120,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: LinearProgressIndicator(
                      value: _progressValue,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4B55D2)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 16),
          child: Column(
            children: [
              SizedBox(height: 20),

              Text(
                currentData['question'],
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getTypeColor(currentData['type']),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getTypeText(currentData['type']),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 30),

              // Квадратные кнопки
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _optionCard(
                        0,
                        currentData['options'][0],
                        showResult ? currentData['correctAnswer'] == 0 : false,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: _optionCard(
                        1,
                        currentData['options'][1],
                        showResult ? currentData['correctAnswer'] == 1 : false,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              if (showResult) ...[
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isCorrect ? Colors.green : Colors.red,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isCorrect ? Icons.check_circle : Icons.error,
                          color: isCorrect ? Colors.green : Colors.red,
                          size: 28,
                        ),
                        SizedBox(width: 12),
                        Text(
                          isCorrect ? 'Молодец! Ты справился! 🎉' : 'Упс! Попробуй еще раз! 💪',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isCorrect ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
              ],

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: selected != null && !showResult ? _checkAnswer : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selected != null ? Color(0xFF4B55D2) : Colors.grey.shade300,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 3,
                  ),
                  child: Text(
                    'Готово',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: selected != null ? Colors.white : Colors.grey.shade600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'vowel': return Color(0xFFDDCCE8);
      case 'consonant': return Color(0xFF99B9FF);
      case 'double_consonant': return Color(0xFF4B55D2);
      default: return Colors.grey;
    }
  }

  String _getTypeText(String type) {
    switch (type) {
      case 'vowel': return 'ГЛАСНАЯ';
      case 'consonant': return 'СОГЛАСНАЯ';
      case 'double_consonant': return 'ДВОЙНАЯ СОГЛАСНАЯ';
      default: return '';
    }
  }

  Widget _optionCard(int idx, String char, bool isCorrectAnswer) {
    final bool isSelected = selected == idx;
    Color borderColor = Colors.grey.shade300;
    Color backgroundColor = Colors.white;
    Color textColor = Colors.black87;

    if (showResult) {
      if (isCorrectAnswer) {
        borderColor = Colors.green;
        backgroundColor = Colors.green.shade50;
        textColor = Colors.green;
      } else if (isSelected && !isCorrectAnswer) {
        borderColor = Colors.red;
        backgroundColor = Colors.red.shade50;
        textColor = Colors.red;
      }
    } else if (isSelected) {
      borderColor = Color(0xFF4B55D2);
      backgroundColor = Color(0xFFEDEAFB);
    }

    return GestureDetector(
      onTap: showResult ? null : () => setState(() {
        selected = idx;
      }),
      child: Container(
        height: 160, // Фиксированная высота для квадратной формы
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: borderColor,
            width: showResult && (isCorrectAnswer || (isSelected && !isCorrectAnswer)) ? 4 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              char,
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            if (showResult && isCorrectAnswer) ...[
              SizedBox(height: 8),
              Icon(Icons.check_circle, color: Colors.green, size: 28),
            ] else if (showResult && isSelected && !isCorrectAnswer) ...[
              SizedBox(height: 8),
              Icon(Icons.cancel, color: Colors.red, size: 28),
            ],
          ],
        ),
      ),
    );
  }
}