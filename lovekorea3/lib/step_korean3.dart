import 'package:flutter/material.dart';
import 'dart:math';

// Класс с базовыми корейскими фразами
class KoreanPhrases {
  static const List<Map<String, dynamic>> greetings = [
    {
      'korean': '안녕하세요',
      'pronunciation': 'аннёнхасеё',
      'meaning': 'Здравствуйте',
      'words': ['안녕하세요']
    },
    {
      'korean': '만나서 반갑습니다',
      'pronunciation': 'маннасо пангапсымнида',
      'meaning': 'Рад встрече',
      'words': ['만나서', '반갑습니다']
    },
    {
      'korean': '잘 지냈어요?',
      'pronunciation': 'чаль чинэссоё?',
      'meaning': 'Как дела?',
      'words': ['잘', '지냈어요?']
    },
    {
      'korean': '감사합니다',
      'pronunciation': 'камсахамнида',
      'meaning': 'Спасибо',
      'words': ['감사합니다']
    },
    {
      'korean': '천만에요',
      'pronunciation': 'чхонманеё',
      'meaning': 'Пожалуйста (ответ на спасибо)',
      'words': ['천만에요']
    },
    {
      'korean': '죄송합니다',
      'pronunciation': 'чвесонхамнида',
      'meaning': 'Извините',
      'words': ['죄송합니다']
    },
    {
      'korean': '안녕히 가세요',
      'pronunciation': 'аннёнхи касеё',
      'meaning': 'До свидания (уходящему)',
      'words': ['안녕히', '가세요']
    },
    {
      'korean': '안녕히 계세요',
      'pronunciation': 'аннёнхи кесеё',
      'meaning': 'До свидания (остающемуся)',
      'words': ['안녕히', '계세요']
    },
  ];

  static const List<Map<String, dynamic>> basicQuestions = [
    {
      'korean': '이름이 뭐예요?',
      'pronunciation': 'ирыми мвоеё?',
      'meaning': 'Как вас зовут?',
      'words': ['이름이', '뭐예요?']
    },
    {
      'korean': '어디에서 왔어요?',
      'pronunciation': 'одиесо васоё?',
      'meaning': 'Откуда вы?',
      'words': ['어디에서', '왔어요?']
    },
    {
      'korean': '몇 살이에요?',
      'pronunciation': 'мёт сариеё?',
      'meaning': 'Сколько вам лет?',
      'words': ['몇', '살이에요?']
    },
    {
      'korean': '뭐 해요?',
      'pronunciation': 'мво хеё?',
      'meaning': 'Что вы делаете?',
      'words': ['뭐', '해요?']
    },
    {
      'korean': '어떻게 지내요?',
      'pronunciation': 'оттокхе чинэё?',
      'meaning': 'Как поживаете?',
      'words': ['어떻게', '지내요?']
    },
    {
      'korean': '한국어 할 줄 아세요?',
      'pronunciation': 'хангуго халь чуль асеё?',
      'meaning': 'Вы говорите по-корейски?',
      'words': ['한국어', '할', '줄', '아세요?']
    },
    {
      'korean': '무슨 일이에요?',
      'pronunciation': 'мусын ириеё?',
      'meaning': 'Что случилось?',
      'words': ['무슨', '일이에요?']
    },
    {
      'korean': '뭐라고 했어요?',
      'pronunciation': 'мвораго хэссоё?',
      'meaning': 'Что вы сказали?',
      'words': ['뭐라고', '했어요?']
    },
  ];

  static const List<Map<String, dynamic>> dailyPhrases = [
    {
      'korean': '저는 학생이에요',
      'pronunciation': 'чоным хаксениеё',
      'meaning': 'Я студент',
      'words': ['저는', '학생이에요']
    },
    {
      'korean': '물 좀 주세요',
      'pronunciation': 'муль чом чусеё',
      'meaning': 'Дайте воды, пожалуйста',
      'words': ['물', '좀', '주세요']
    },
    {
      'korean': '배고파요',
      'pronunciation': 'пэгопаё',
      'meaning': 'Я голоден',
      'words': ['배고파요']
    },
    {
      'korean': '목말라요',
      'pronunciation': 'монгмаллаё',
      'meaning': 'Я хочу пить',
      'words': ['목말라요']
    },
    {
      'korean': '잘 자요',
      'pronunciation': 'чаль чаё',
      'meaning': 'Спокойной ночи',
      'words': ['잘', '자요']
    },
    {
      'korean': '좋은 아침이에요',
      'pronunciation': 'чоын ачимиеё',
      'meaning': 'Доброе утро',
      'words': ['좋은', '아침이에요']
    },
    {
      'korean': '잘 먹겠습니다',
      'pronunciation': 'чаль моккетсымнида',
      'meaning': 'Приятного аппетита',
      'words': ['잘', '먹겠습니다']
    },
    {
      'korean': '잘 먹었습니다',
      'pronunciation': 'чаль могоссымнида',
      'meaning': 'Спасибо за еду',
      'words': ['잘', '먹었습니다']
    },
  ];

  static const List<Map<String, dynamic>> shopping = [
    {
      'korean': '얼마예요?',
      'pronunciation': 'ольмаеё?',
      'meaning': 'Сколько это стоит?',
      'words': ['얼마예요?']
    },
    {
      'korean': '이거 주세요',
      'pronunciation': 'иго чусеё',
      'meaning': 'Дайте это, пожалуйста',
      'words': ['이거', '주세요']
    },
    {
      'korean': '카드 돼요?',
      'pronunciation': 'кады твеё?',
      'meaning': 'Можно картой?',
      'words': ['카드', '돼요?']
    },
    {
      'korean': '계산서 주세요',
      'pronunciation': 'кесансо чусеё',
      'meaning': 'Чек, пожалуйста',
      'words': ['계산서', '주세요']
    },
    {
      'korean': '더 큰 거 있어요?',
      'pronunciation': 'то кын го иссоё?',
      'meaning': 'Есть побольше?',
      'words': ['더', '큰', '거', '있어요?']
    },
    {
      'korean': '할인 돼요?',
      'pronunciation': 'харин твеё?',
      'meaning': 'Есть скидка?',
      'words': ['할인', '돼요?']
    },
    {
      'korean': '이거 어때요?',
      'pronunciation': 'иго оттэё?',
      'meaning': 'Как вам это?',
      'words': ['이거', '어때요?']
    },
    {
      'korean': '사고 싶어요',
      'pronunciation': 'саго сипоё',
      'meaning': 'Я хочу купить',
      'words': ['사고', '싶어요']
    },
  ];

  static List<Map<String, dynamic>> generatePhraseQuestions(int categoryIndex, int count) {
    final random = Random();
    final List<Map<String, dynamic>> categoryPhrases;

    switch (categoryIndex) {
      case 0:
        categoryPhrases = greetings;
        break;
      case 1:
        categoryPhrases = basicQuestions;
        break;
      case 2:
        categoryPhrases = dailyPhrases;
        break;
      case 3:
        categoryPhrases = shopping;
        break;
      default:
        categoryPhrases = greetings;
    }

    final questions = <Map<String, dynamic>>[];
    for (int i = 0; i < min(count, categoryPhrases.length); i++) {
      final index = random.nextInt(categoryPhrases.length);
      final phrase = categoryPhrases[index];

      final shuffledWords = List<String>.from(phrase['words'] as List<String>);
      shuffledWords.shuffle(random);

      questions.add({
        'question': 'Составьте фразу',
        'translation': phrase['meaning'],
        'pronunciation': phrase['pronunciation'],
        'korean': phrase['korean'],
        'words': phrase['words'],
        'shuffledWords': shuffledWords,
        'category': categoryIndex,
      });
    }
    return questions;
  }
}

// Главный экран с выбором уровней
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: SingleChildScrollView( // ⬅️ ДОБАВЛЕНО
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Заголовок приложения
              Container(
                margin: const EdgeInsets.only(bottom: 30, top: 20), // ⬅️ УМЕНЬШЕНО
                child: Column(
                  children: [
                    Container(
                      width: 80, // ⬅️ УМЕНЬШЕНО с 100
                      height: 80, // ⬅️ УМЕНЬШЕНО с 100
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C63FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.language,
                        size: 40, // ⬅️ УМЕНЬШЕНО с 50
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15), // ⬅️ УМЕНЬШЕНО с 20
                    const Text(
                      'Step by Korean',
                      style: TextStyle(
                        fontSize: 28, // ⬅️ УМЕНЬШЕНО с 32
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 8), // ⬅️ УМЕНЬШЕНО с 10
                    const Text(
                      'Изучайте корейский язык шаг за шагом',
                      style: TextStyle(
                        fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // Карточки уровней
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20), // ⬅️ УМЕНЬШЕНО с 30
                child: Column(
                  children: [
                    // Уровень 3
                    _LevelCard(
                      level: '3 Уровень',
                      title: 'Step by Korean A.K 3',
                      subtitle: 'Простые фразы',
                      color: const Color(0xFF4A87A5),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StepKorean3Screen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Дополнительный отступ
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// Карточка уровня - ИСПРАВЛЕНО!
class _LevelCard extends StatelessWidget {
  final String level;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _LevelCard({
    required this.level,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15), // ⬅️ УМЕНЬШЕНО с 20
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15), // ⬅️ УМЕНЬШЕНО с 20
          border: Border.all(color: color.withOpacity(0.3), width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 45, // ⬅️ УМЕНЬШЕНО с 50
              height: 45, // ⬅️ УМЕНЬШЕНО с 50
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10), // ⬅️ УМЕНЬШЕНО с 12
              ),
              child: Center(
                child: Text(
                  level.split(' ')[0],
                  style: TextStyle(
                    fontSize: 18, // ⬅️ УМЕНЬШЕНО с 20
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12), // ⬅️ УМЕНЬШЕНО с 15
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16, // ⬅️ УМЕНЬШЕНО с 18
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    maxLines: 1, // ⬅️ ДОБАВЛЕНО
                    overflow: TextOverflow.ellipsis, // ⬅️ ДОБАВЛЕНО
                  ),
                  const SizedBox(height: 4), // ⬅️ УМЕНЬШЕНО с 5
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11, // ⬅️ УМЕНЬШЕНО с 12
                      color: Colors.grey,
                    ),
                    maxLines: 1, // ⬅️ ДОБАВЛЕНО
                    overflow: TextOverflow.ellipsis, // ⬅️ ДОБАВЛЕНО
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey,
              size: 16, // ⬅️ УМЕНЬШЕНО с 20
            ),
          ],
        ),
      ),
    );
  }
}

// Экран третьего уровня - Простые фразы - ИСПРАВЛЕНО!
class StepKorean3Screen extends StatefulWidget {
  const StepKorean3Screen({super.key});

  @override
  State<StepKorean3Screen> createState() => _StepKorean3ScreenState();
}

class _StepKorean3ScreenState extends State<StepKorean3Screen> {
  int _selectedCategory = 0;
  final List<String> _categories = const [
    'Приветствия',
    'Основные вопросы',
    'Повседневные фразы',
    'Покупки',
  ];

  final List<Color> _categoryColors = const [
    Color(0xFF47A7EA),
    Color(0xFF99B9FF),
    Color(0xFFF1D753),
    Color(0xFF5C9C8B),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: Column(
          children: [
            // Простой заголовок без градиента
            Container(
              padding: const EdgeInsets.all(15), // ⬅️ УМЕНЬШЕНО с 20
              color: _categoryColors[_selectedCategory],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero, // ⬅️ ДОБАВЛЕНО
                        constraints: const BoxConstraints(), // ⬅️ ДОБАВЛЕНО
                      ),
                      const SizedBox(width: 8), // ⬅️ УМЕНЬШЕНО с 10
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '3 Уровень',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4), // ⬅️ УМЕНЬШЕНО с 8
                            const Text(
                              'Step by Korean A.K 3',
                              style: TextStyle(
                                fontSize: 18, // ⬅️ УМЕНЬШЕНО с 24
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Text(
                              'Простые фразы',
                              style: TextStyle(
                                fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Категории - ИСПРАВЛЕНО!
            SizedBox(
              height: 60, // ⬅️ УМЕНЬШЕНО с 70
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = index;
                      });
                    },
                    child: Container(
                      width: 90, // ⬅️ УМЕНЬШЕНО с 100
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: _selectedCategory == index
                            ? _categoryColors[index]
                            : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _selectedCategory == index
                              ? _categoryColors[index]
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _categories[index],
                          style: TextStyle(
                            fontSize: 12, // ⬅️ УМЕНЬШЕНО с 14
                            fontWeight: FontWeight.w600,
                            color: _selectedCategory == index
                                ? Colors.white
                                : Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Сетка фраз - ИСПРАВЛЕНО!
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10, // ⬅️ УМЕНЬШЕНО с 12
                  mainAxisSpacing: 10, // ⬅️ УМЕНЬШЕНО с 12
                  childAspectRatio: 1.2, // ⬅️ ИЗМЕНЕНО с 1.5 для лучшего отображения
                ),
                itemCount: 8,
                itemBuilder: (context, index) {
                  final Color cardColor = _categoryColors[_selectedCategory];

                  final Map<String, dynamic> phrase;
                  switch (_selectedCategory) {
                    case 0:
                      phrase = KoreanPhrases.greetings[index];
                      break;
                    case 1:
                      phrase = KoreanPhrases.basicQuestions[index];
                      break;
                    case 2:
                      phrase = KoreanPhrases.dailyPhrases[index];
                      break;
                    case 3:
                      phrase = KoreanPhrases.shopping[index];
                      break;
                    default:
                      phrase = KoreanPhrases.greetings[index];
                  }

                  return Container(
                    padding: const EdgeInsets.all(6), // ⬅️ УМЕНЬШЕНО с 8
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: cardColor.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            phrase['korean'],
                            style: TextStyle(
                              fontSize: 15, // ⬅️ УМЕНЬШЕНО с 18
                              fontWeight: FontWeight.bold,
                              color: cardColor,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Flexible(
                          child: Text(
                            phrase['pronunciation'],
                            style: const TextStyle(
                              fontSize: 12, // ⬅️ УМЕНЬШЕНО с 14
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(
                              phrase['meaning'],
                              style: const TextStyle(
                                fontSize: 12, // ⬅️ УМЕНЬШЕНО с 14
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Простая кнопка теста
            Container(
              margin: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PhraseTestScreen(
                        categoryIndex: _selectedCategory,
                        categoryName: _categories[_selectedCategory],
                        categoryColor: _categoryColors[_selectedCategory],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _categoryColors[_selectedCategory],
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), // ⬅️ УМЕНЬШЕНО
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // ⬅️ УМЕНЬШЕНО с 15
                  ),
                ),
                child: const Text(
                  'Пройти тест',
                  style: TextStyle(
                    fontSize: 16, // ⬅️ УМЕНЬШЕНО с 18
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Экран теста - ИСПРАВЛЕНО!
class PhraseTestScreen extends StatefulWidget {
  final int categoryIndex;
  final String categoryName;
  final Color categoryColor;

  const PhraseTestScreen({
    super.key,
    required this.categoryIndex,
    required this.categoryName,
    required this.categoryColor,
  });

  @override
  State<PhraseTestScreen> createState() => _PhraseTestScreenState();
}

class _PhraseTestScreenState extends State<PhraseTestScreen> {
  late List<Map<String, dynamic>> _questions;
  int _currentQuestionIndex = 0;
  final List<String> _selectedWords = [];
  List<String> _availableWords = [];
  bool _isAnswered = false;
  bool _isCorrect = false;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _questions = KoreanPhrases.generatePhraseQuestions(widget.categoryIndex, 8);
    _loadQuestion();
  }

  void _loadQuestion() {
    setState(() {
      _selectedWords.clear();
      _availableWords = List<String>.from(_questions[_currentQuestionIndex]['shuffledWords'] as List<String>);
      _isAnswered = false;
    });
  }

  void _selectWord(int index) {
    if (_isAnswered) return;

    setState(() {
      final word = _availableWords[index];
      _selectedWords.add(word);
      _availableWords.removeAt(index);
    });
  }

  void _removeWord(int index) {
    if (_isAnswered) return;

    setState(() {
      final word = _selectedWords[index];
      _availableWords.add(word);
      _selectedWords.removeAt(index);
    });
  }

  void _checkAnswer() {
    if (_isAnswered) return;

    final correctWords = _questions[_currentQuestionIndex]['words'] as List<String>;
    final selectedPhrase = _selectedWords.join(' ');
    final correctPhrase = correctWords.join(' ');

    final isCorrect = selectedPhrase == correctPhrase;

    setState(() {
      _isAnswered = true;
      _isCorrect = isCorrect;

      if (isCorrect) {
        _score += 10;
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _loadQuestion();
        });
      } else {
        _showResults();
      }
    });
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Результат теста',
          style: TextStyle(
            color: widget.categoryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18, // ⬅️ УМЕНЬШЕНО
          ),
        ),
        content: SingleChildScrollView( // ⬅️ ДОБАВЛЕНО
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 5),
              Text(
                'Вы набрали $_score очков',
                style: const TextStyle(fontSize: 16), // ⬅️ УМЕНЬШЕНО
              ),
              const SizedBox(height: 10),
              Text(
                '${((_score / (_questions.length * 10)) * 100).round()}%',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.categoryColor,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Вернуться', style: TextStyle(fontSize: 14)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              if (mounted) {
                setState(() {
                  _currentQuestionIndex = 0;
                  _score = 0;
                  _questions = KoreanPhrases.generatePhraseQuestions(widget.categoryIndex, 8);
                  _loadQuestion();
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.categoryColor,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), // ⬅️ УМЕНЬШЕНО
            ),
            child: const Text(
              'Повторить',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: Column(
          children: [
            // Простой заголовок
            Container(
              padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
              color: widget.categoryColor,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Тест: ${widget.categoryName}',
                          style: const TextStyle(
                            fontSize: 16, // ⬅️ УМЕНЬШЕНО с 20
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Вопрос ${_currentQuestionIndex + 1}/${_questions.length}',
                          style: const TextStyle(
                            fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '$_score',
                    style: const TextStyle(
                      fontSize: 20, // ⬅️ УМЕНЬШЕНО с 24
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Основной контент
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                child: Column(
                  children: [
                    // Вопрос
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: widget.categoryColor),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Составьте фразу:',
                            style: TextStyle(
                              fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8), // ⬅️ УМЕНЬШЕНО с 12
                          Text(
                            currentQuestion['translation'],
                            style: const TextStyle(
                              fontSize: 20, // ⬅️ УМЕНЬШЕНО с 24
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16), // ⬅️ УМЕНЬШЕНО с 20

                    // Результат
                    if (_isAnswered)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                        decoration: BoxDecoration(
                          color: _isCorrect ? Colors.green.shade50 : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _isCorrect ? Colors.green : Colors.red,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isCorrect ? '✓ Правильно!' : '✗ Неправильно',
                              style: TextStyle(
                                fontSize: 16, // ⬅️ УМЕНЬШЕНО с 18
                                fontWeight: FontWeight.bold,
                                color: _isCorrect ? Colors.green : Colors.red,
                              ),
                            ),
                            const SizedBox(height: 6), // ⬅️ УМЕНЬШЕНО с 8
                            Text(
                              currentQuestion['korean'],
                              style: const TextStyle(
                                fontSize: 18, // ⬅️ УМЕНЬШЕНО с 20
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              currentQuestion['pronunciation'],
                              style: const TextStyle(
                                fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Выберите слова в правильном порядке',
                          style: TextStyle(
                            fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                    const SizedBox(height: 16), // ⬅️ УМЕНЬШЕНО с 20

                    // Собранная фраза
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Wrap(
                        spacing: 6, // ⬅️ УМЕНЬШЕНО с 8
                        runSpacing: 6, // ⬅️ УМЕНЬШЕНО с 8
                        children: List.generate(
                          _selectedWords.length,
                              (index) => GestureDetector(
                            onTap: () => _removeWord(index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12, // ⬅️ УМЕНЬШЕНО с 16
                                vertical: 8, // ⬅️ УМЕНЬШЕНО с 12
                              ),
                              decoration: BoxDecoration(
                                color: widget.categoryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                _selectedWords[index],
                                style: const TextStyle(
                                  fontSize: 14, // ⬅️ УМЕНЬШЕНО с 18
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16), // ⬅️ УМЕНЬШЕНО с 20

                    // Доступные слова
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8), // ⬅️ УМЕНЬШЕНО с 12
                      child: Text(
                        'Выберите слова:',
                        style: TextStyle(
                          fontSize: 16, // ⬅️ УМЕНЬШЕНО с 18
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Wrap(
                      spacing: 6, // ⬅️ УМЕНЬШЕНО с 8
                      runSpacing: 6, // ⬅️ УМЕНЬШЕНО с 8
                      children: List.generate(
                        _availableWords.length,
                            (index) => GestureDetector(
                          onTap: () => _selectWord(index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12, // ⬅️ УМЕНЬШЕНО с 16
                              vertical: 8, // ⬅️ УМЕНЬШЕНО с 12
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: widget.categoryColor,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              _availableWords[index],
                              style: TextStyle(
                                fontSize: 14, // ⬅️ УМЕНЬШЕНО с 16
                                fontWeight: FontWeight.w600,
                                color: widget.categoryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Кнопка
            Container(
              padding: const EdgeInsets.all(12), // ⬅️ УМЕНЬШЕНО с 16
              color: Colors.white,
              child: ElevatedButton(
                onPressed: _selectedWords.isNotEmpty && !_isAnswered
                    ? _checkAnswer
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.categoryColor,
                  padding: const EdgeInsets.symmetric(vertical: 12), // ⬅️ УМЕНЬШЕНО с 16
                  minimumSize: const Size(double.infinity, 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // ⬅️ УМЕНЬШЕНО с 12
                  ),
                ),
                child: Text(
                  _isAnswered ? 'Дальше' : 'Проверить',
                  style: const TextStyle(
                    fontSize: 16, // ⬅️ УМЕНЬШЕНО с 18
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Главное приложение
class KoreanLearningApp extends StatelessWidget {
  const KoreanLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Step by Korean',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

void main() {
  runApp(const KoreanLearningApp());
}