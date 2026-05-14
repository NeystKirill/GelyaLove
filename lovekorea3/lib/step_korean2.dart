import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// Главный экран приложения
void main() {
  runApp(const KoreanLearningApp());
}

class KoreanLearningApp extends StatelessWidget {
  const KoreanLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Step by Korean',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/step1': (context) => const StepKorean1Screen(),
        '/step2': (context) => const StepKorean2Screen(),
      },
    );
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Заголовок приложения
              Container(
                margin: const EdgeInsets.only(bottom: 30, top: 20),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6C63FF), Color(0xFF9D4EDD)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.3),
                            blurRadius: 15,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.language,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Step by Korean',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Изучайте корейский язык шаг за шагом',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // Карточки уровней
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // Уровень 1
                    _LevelCard(
                      level: '1 Уровень',
                      title: 'Корейские числительные',
                      subtitle: 'Числа от 1 до 100',
                      color: const Color(0xFF6C63FF),
                      onTap: () {
                        Navigator.pushNamed(context, '/step1');
                      },
                    ),
                    const SizedBox(height: 15),

                    // Уровень 2
                    _LevelCard(
                      level: '2 Уровень',
                      title: 'Step by Korean A.K 2',
                      subtitle: 'Базовые слова',
                      color: const Color(0xFF99B9FF),
                      onTap: () {
                        Navigator.pushNamed(context, '/step2');
                      },
                    ),
                  ],
                ),
              ),

              // Дополнительная информация
              Container(
                margin: const EdgeInsets.only(top: 30, bottom: 20),
                padding: const EdgeInsets.all(15),
                child: const Column(
                  children: [
                    Text(
                      '✨ Начните с первого уровня и постепенно переходите к следующему!',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Каждый уровень содержит новые слова и тесты',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Карточка уровня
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
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
          border: Border.all(color: color.withOpacity(0.3), width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  level.split(' ')[0],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// Класс с базовыми корейскими словами (расширенный)
class KoreanBasicWords {
  static const List<Map<String, String>> greetings = [
    {'korean': '안녕하세요', 'pronunciation': 'аннёнхасеё', 'meaning': 'здравствуйте'},
    {'korean': '안녕', 'pronunciation': 'аннён', 'meaning': 'привет'},
    {'korean': '감사합니다', 'pronunciation': 'камсахамнида', 'meaning': 'спасибо'},
    {'korean': '죄송합니다', 'pronunciation': 'чвесонхамнида', 'meaning': 'извините'},
    {'korean': '네', 'pronunciation': 'нэ', 'meaning': 'да'},
    {'korean': '아니요', 'pronunciation': 'анийо', 'meaning': 'нет'},
    {'korean': '안녕히 가세요', 'pronunciation': 'аннёнхи касеё', 'meaning': 'до свидания (уходящий)'},
    {'korean': '안녕히 계세요', 'pronunciation': 'аннёнхи кесеё', 'meaning': 'до свидания (остающийся)'},
    {'korean': '만나서 반갑습니다', 'pronunciation': 'маннасо пангапсымнида', 'meaning': 'рад встрече'},
    {'korean': '잘 지내요', 'pronunciation': 'чаль чинэё', 'meaning': 'как дела?'},
  ];

  static const List<Map<String, String>> family = [
    {'korean': '가족', 'pronunciation': 'каджок', 'meaning': 'семья'},
    {'korean': '어머니', 'pronunciation': 'омони', 'meaning': 'мама'},
    {'korean': '아버지', 'pronunciation': 'абоджи', 'meaning': 'папа'},
    {'korean': '형', 'pronunciation': 'хён', 'meaning': 'ст. брат (муж)'},
    {'korean': '오빠', 'pronunciation': 'оппа', 'meaning': 'ст. брат (жен)'},
    {'korean': '누나', 'pronunciation': 'нуна', 'meaning': 'ст. сестра (муж)'},
    {'korean': '언니', 'pronunciation': 'онни', 'meaning': 'ст. сестра (жен)'},
    {'korean': '동생', 'pronunciation': 'тонсен', 'meaning': 'мл. брат/сестра'},
    {'korean': '친구', 'pronunciation': 'чину', 'meaning': 'друг'},
    {'korean': '사람', 'pronunciation': 'сарам', 'meaning': 'человек'},
  ];

  static const List<Map<String, String>> food = [
    {'korean': '음식', 'pronunciation': 'ымщик', 'meaning': 'еда'},
    {'korean': '밥', 'pronunciation': 'пап', 'meaning': 'рис'},
    {'korean': '김치', 'pronunciation': 'кимчи', 'meaning': 'кимчи'},
    {'korean': '물', 'pronunciation': 'муль', 'meaning': 'вода'},
    {'korean': '고기', 'pronunciation': 'коги', 'meaning': 'мясо'},
    {'korean': '생선', 'pronunciation': 'сенсон', 'meaning': 'рыба'},
    {'korean': '과일', 'pronunciation': 'кваиль', 'meaning': 'фрукты'},
    {'korean': '채소', 'pronunciation': 'чхесо', 'meaning': 'овощи'},
    {'korean': '빵', 'pronunciation': 'ппан', 'meaning': 'хлеб'},
    {'korean': '커피', 'pronunciation': 'кхопи', 'meaning': 'кофе'},
  ];

  static const List<Map<String, String>> colors = [
    {'korean': '색깔', 'pronunciation': 'сэккхаль', 'meaning': 'цвет'},
    {'korean': '빨간색', 'pronunciation': 'ппальгансэк', 'meaning': 'красный'},
    {'korean': '파란색', 'pronunciation': 'пхарансэк', 'meaning': 'синий'},
    {'korean': '초록색', 'pronunciation': 'чхороксэк', 'meaning': 'зелёный'},
    {'korean': '노란색', 'pronunciation': 'норансэк', 'meaning': 'жёлтый'},
    {'korean': '검은색', 'pronunciation': 'комынсэк', 'meaning': 'чёрный'},
    {'korean': '하얀색', 'pronunciation': 'хаянсэк', 'meaning': 'белый'},
    {'korean': '보라색', 'pronunciation': 'поражэк', 'meaning': 'фиолетовый'},
    {'korean': '분홍색', 'pronunciation': 'пунхонсэк', 'meaning': 'розовый'},
    {'korean': '주황색', 'pronunciation': 'чжуансэк', 'meaning': 'оранжевый'},
  ];

  static const List<Map<String, String>> animals = [
    {'korean': '동물', 'pronunciation': 'тонмуль', 'meaning': 'животные'},
    {'korean': '개', 'pronunciation': 'кэ', 'meaning': 'собака'},
    {'korean': '고양이', 'pronunciation': 'коянъи', 'meaning': 'кошка'},
    {'korean': '사자', 'pronunciation': 'саджа', 'meaning': 'лев'},
    {'korean': '호랑이', 'pronunciation': 'хорани', 'meaning': 'тигр'},
    {'korean': '코끼리', 'pronunciation': 'кхоккири', 'meaning': 'слон'},
    {'korean': '토끼', 'pronunciation': 'тхокки', 'meaning': 'кролик'},
    {'korean': '새', 'pronunciation': 'сэ', 'meaning': 'птица'},
    {'korean': '물고기', 'pronunciation': 'мулькоги', 'meaning': 'рыба'},
    {'korean': '말', 'pronunciation': 'маль', 'meaning': 'лошадь'},
  ];

  static const List<Map<String, String>> travel = [
    {'korean': '여행', 'pronunciation': 'ёхэн', 'meaning': 'путешествие'},
    {'korean': '공항', 'pronunciation': 'конхан', 'meaning': 'аэропорт'},
    {'korean': '호텔', 'pronunciation': 'хотхэль', 'meaning': 'отель'},
    {'korean': '가방', 'pronunciation': 'кабан', 'meaning': 'сумка'},
    {'korean': '비행기', 'pronunciation': 'пихэнги', 'meaning': 'самолёт'},
    {'korean': '기차', 'pronunciation': 'кичха', 'meaning': 'поезд'},
    {'korean': '버스', 'pronunciation': 'попсы', 'meaning': 'автобус'},
    {'korean': '지도', 'pronunciation': 'чидо', 'meaning': 'карта'},
    {'korean': '여권', 'pronunciation': 'ёквон', 'meaning': 'паспорт'},
    {'korean': '관광', 'pronunciation': 'квангуан', 'meaning': 'туризм'},
  ];

  static const List<Map<String, String>> daily = [
    {'korean': '하루', 'pronunciation': 'хару', 'meaning': 'день'},
    {'korean': '일', 'pronunciation': 'иль', 'meaning': 'работа'},
    {'korean': '학교', 'pronunciation': 'хаккё', 'meaning': 'школа'},
    {'korean': '회사', 'pronunciation': 'хвеса', 'meaning': 'офис'},
    {'korean': '시간', 'pronunciation': 'щиган', 'meaning': 'время'},
    {'korean': '집', 'pronunciation': 'чип', 'meaning': 'дом'},
    {'korean': '거리', 'pronunciation': 'кори', 'meaning': 'улица'},
    {'korean': '도시', 'pronunciation': 'тощи', 'meaning': 'город'},
    {'korean': '나라', 'pronunciation': 'нара', 'meaning': 'страна'},
    {'korean': '세계', 'pronunciation': 'сеге', 'meaning': 'мир'},
  ];

  static List<Map<String, dynamic>> generateTestQuestions(int categoryIndex, int count) {
    final random = Random();
    final questions = <Map<String, dynamic>>[];

    List<Map<String, String>> categoryWords;
    switch (categoryIndex) {
      case 0:
        categoryWords = greetings;
        break;
      case 1:
        categoryWords = family;
        break;
      case 2:
        categoryWords = food;
        break;
      case 3:
        categoryWords = colors;
        break;
      case 4:
        categoryWords = animals;
        break;
      case 5:
        categoryWords = travel;
        break;
      case 6:
        categoryWords = daily;
        break;
      default:
        categoryWords = greetings;
    }

    for (int i = 0; i < min(count, categoryWords.length); i++) {
      final index = random.nextInt(categoryWords.length);
      final word = categoryWords[index];

      final wrongAnswers = <String>[];
      while (wrongAnswers.length < 3) {
        final wrongIndex = random.nextInt(categoryWords.length);
        if (wrongIndex != index && !wrongAnswers.contains(categoryWords[wrongIndex]['meaning'])) {
          wrongAnswers.add(categoryWords[wrongIndex]['meaning']!);
        }
      }

      final allAnswers = [word['meaning']!, ...wrongAnswers]..shuffle(random);
      final correctIndex = allAnswers.indexOf(word['meaning']!);

      questions.add({
        'question': 'Что означает это слово?',
        'korean': word['korean'],
        'pronunciation': word['pronunciation'],
        'answers': allAnswers,
        'correct': correctIndex,
        'category': categoryIndex,
      });
    }

    return questions;
  }
}

// Экран второго уровня - ИСПРАВЛЕНО с новыми цветами!
class StepKorean2Screen extends StatefulWidget {
  const StepKorean2Screen({super.key});

  @override
  State<StepKorean2Screen> createState() => _StepKorean2ScreenState();
}

class _StepKorean2ScreenState extends State<StepKorean2Screen> with TickerProviderStateMixin {
  int _selectedCategory = 0;
  final List<String> _categories = const [
    'Приветствия',
    'Семья',
    'Еда',
    'Цвета',
    'Животные',
    'Путешествие',
    'Повседневное',
  ];

  // ИЗМЕНЕНЫ ЦВЕТА:
  final List<Color> _categoryColors = const [
    Color(0xFF99B9FF), // Приветствия - светло-синий
    Color(0xFFFF99B9), // Семья - розовый
    Color(0xFF000080), // Еда - ТЕМНО-СИНИЙ (navy)
    Color(0xFFFFB999), // Цвета - оранжевый
    Color(0xFFD999FF), // Животные - фиолетовый
    Color(0xFFB8860B), // Путешествие - ТЕМНО-ЖЕЛТЫЙ (dark golden)
    Color(0xFF4B0082), // Повседневное - ТЕМНО-ФИОЛЕТОВЫЙ (indigo)
  ];

  final List<IconData> _categoryIcons = const [
    Icons.waving_hand,
    Icons.family_restroom,
    Icons.restaurant,
    Icons.color_lens,
    Icons.pets,
    Icons.flight,
    Icons.home,
  ];

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: Column(
          children: [
            // Заголовок уровня
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _categoryColors[_selectedCategory],
                    _categoryColors[_selectedCategory].withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: _categoryColors[_selectedCategory].withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Кнопка назад и заголовок
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 5),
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
                                '2 Уровень',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Step by Korean A.K 2',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Text(
                              'Базовые слова',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Прогресс изучения
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _categories[_selectedCategory],
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                '10 слов',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '0/10',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Категории (горизонтальный список)
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      width: 70,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: _selectedCategory == index
                            ? _categoryColors[index]
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: _selectedCategory == index
                                ? _categoryColors[index].withOpacity(0.3)
                                : Colors.grey.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                        border: Border.all(
                          color: _selectedCategory == index
                              ? _categoryColors[index]
                              : Colors.grey.shade200,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _categoryIcons[index],
                            color: _selectedCategory == index
                                ? Colors.white
                                : _categoryColors[index],
                            size: 20,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _categories[index],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: _selectedCategory == index
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Сетка слов
            Expanded(
              child: _buildWordsGrid(),
            ),

            // Кнопка теста с анимацией пульсации
            ScaleTransition(
              scale: Tween(begin: 0.98, end: 1.02).animate(
                CurvedAnimation(
                  parent: _pulseController,
                  curve: Curves.easeInOut,
                ),
              ),
              child: Container(
                margin: const EdgeInsets.all(12),
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(15),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TestScreen(
                            categoryIndex: _selectedCategory,
                            categoryName: _categories[_selectedCategory],
                            categoryColor: _categoryColors[_selectedCategory],
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _categoryColors[_selectedCategory],
                            _categoryColors[_selectedCategory].withOpacity(0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.quiz_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Тест (10 вопросов)',
                            style: TextStyle(
                              fontSize: 15,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWordsGrid() {
    List<Map<String, String>> words;

    switch (_selectedCategory) {
      case 0:
        words = KoreanBasicWords.greetings;
        break;
      case 1:
        words = KoreanBasicWords.family;
        break;
      case 2:
        words = KoreanBasicWords.food;
        break;
      case 3:
        words = KoreanBasicWords.colors;
        break;
      case 4:
        words = KoreanBasicWords.animals;
        break;
      case 5:
        words = KoreanBasicWords.travel;
        break;
      case 6:
        words = KoreanBasicWords.daily;
        break;
      default:
        words = KoreanBasicWords.greetings;
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.3,
      ),
      itemCount: words.length,
      itemBuilder: (context, index) {
        final word = words[index];
        final Color cardColor = _categoryColors[_selectedCategory];

        return _WordCard(
          word: word,
          cardColor: cardColor,
        );
      },
    );
  }
}

// Карточка слова
class _WordCard extends StatelessWidget {
  final Map<String, String> word;
  final Color cardColor;

  const _WordCard({
    required this.word,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cardColor.withOpacity(0.2), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Корейское слово
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  word['korean']!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: cardColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

            const SizedBox(height: 3),

            // Произношение
            Flexible(
              child: Text(
                word['pronunciation']!,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            const SizedBox(height: 3),

            // Перевод
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  word['meaning']!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: cardColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Экран теста
class TestScreen extends StatefulWidget {
  final int categoryIndex;
  final String categoryName;
  final Color categoryColor;

  const TestScreen({
    super.key,
    required this.categoryIndex,
    required this.categoryName,
    required this.categoryColor,
  });

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> with SingleTickerProviderStateMixin {
  late List<Map<String, dynamic>> _questions;
  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _score = 0;
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _questions = KoreanBasicWords.generateTestQuestions(widget.categoryIndex, 10);

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: (_currentQuestionIndex + 1) / _questions.length,
      end: (_currentQuestionIndex + 2) / _questions.length,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleAnswer(int index) {
    if (_isAnswered) return;

    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;

      if (index == _questions[_currentQuestionIndex]['correct']) {
        _score++;
      }

      _animationController.forward();

      // Переход к следующему вопросу через 1.5 секунды
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          if (_currentQuestionIndex < _questions.length - 1) {
            setState(() {
              _currentQuestionIndex++;
              _selectedAnswerIndex = null;
              _isAnswered = false;
              _animationController.reset();
              _progressAnimation = Tween<double>(
                begin: (_currentQuestionIndex + 1) / _questions.length,
                end: (_currentQuestionIndex + 2) / _questions.length,
              ).animate(_animationController);
            });
          } else {
            // Показать результаты
            _showResults();
          }
        }
      });
    });
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ResultsDialog(
        score: _score,
        totalQuestions: _questions.length,
        categoryColor: widget.categoryColor,
        onRestart: () {
          Navigator.pop(context);
          if (mounted) {
            setState(() {
              _currentQuestionIndex = 0;
              _score = 0;
              _selectedAnswerIndex = null;
              _isAnswered = false;
              _questions = KoreanBasicWords.generateTestQuestions(widget.categoryIndex, 10);
            });
          }
        },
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
            // Заголовок и прогресс
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: widget.categoryColor.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black87),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Тест: ${widget.categoryName}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: widget.categoryColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  'Вопрос ${_currentQuestionIndex + 1}/${_questions.length}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '$_score',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: widget.categoryColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Анимированный прогресс-бар
                  Stack(
                    children: [
                      Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _progressAnimation,
                        builder: (context, child) {
                          return Container(
                            height: 6,
                            width: MediaQuery.of(context).size.width * 0.8 *
                                ((_currentQuestionIndex + 1) / _questions.length),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  widget.categoryColor,
                                  widget.categoryColor.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Вопрос
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Корейское слово
                    ScaleTransition(
                      scale: Tween(begin: 0.5, end: 1.0).animate(
                        CurvedAnimation(
                          parent: _animationController,
                          curve: Curves.elasticOut,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: widget.categoryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: widget.categoryColor.withOpacity(0.3)),
                        ),
                        child: Column(
                          children: [
                            Text(
                              currentQuestion['korean'],
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: widget.categoryColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              currentQuestion['pronunciation'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                                color: Colors.black54,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Варианты ответов
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: currentQuestion['answers'].length,
                      itemBuilder: (context, index) {
                        final isCorrect = index == currentQuestion['correct'];
                        final isSelected = _selectedAnswerIndex == index;

                        Color? backgroundColor;
                        if (_isAnswered) {
                          if (isCorrect) {
                            backgroundColor = Colors.green.shade50;
                          } else if (isSelected && !isCorrect) {
                            backgroundColor = Colors.red.shade50;
                          }
                        }

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Material(
                            borderRadius: BorderRadius.circular(12),
                            elevation: isSelected ? 3 : 1,
                            child: InkWell(
                              onTap: () => _handleAnswer(index),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: backgroundColor ?? Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? widget.categoryColor
                                        : Colors.grey.shade200,
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? widget.categoryColor
                                            : Colors.grey.shade100,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          String.fromCharCode(65 + index), // A, B, C, D
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.white
                                                : Colors.grey,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        currentQuestion['answers'][index],
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: isSelected
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: _isAnswered && isCorrect
                                              ? Colors.green.shade700
                                              : Colors.black87,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (_isAnswered && isCorrect)
                                      const Icon(Icons.check_circle, color: Colors.purple, size: 20),
                                    if (_isAnswered && isSelected && !isCorrect)
                                      const Icon(Icons.cancel, color: Colors.red, size: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Диалог с результатами
class ResultsDialog extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final Color categoryColor;
  final VoidCallback onRestart;

  const ResultsDialog({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.categoryColor,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (score / totalQuestions) * 100;
    String resultText = '';

    if (percentage >= 90) {
      resultText = 'Отлично! 🎯';
    } else if (percentage >= 70) {
      resultText = 'Хорошо! 👍';
    } else if (percentage >= 50) {
      resultText = 'Неплохо! 💪';
    } else {
      resultText = 'Попробуй еще! 🌟';
    }

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Анимация результата
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      categoryColor,
                      categoryColor.withOpacity(0.7),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: categoryColor.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '$score/$totalQuestions',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Результат',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: categoryColor,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                resultText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 15),

              // Процентный результат
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${percentage.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: categoryColor,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(color: categoryColor),
                      ),
                      child: Text(
                        'Выйти',
                        style: TextStyle(
                          color: categoryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        onRestart();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: categoryColor,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Повторить',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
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
}

// ЭКРАН ПЕРВОГО УРОВНЯ
class StepKorean1Screen extends StatelessWidget {
  const StepKorean1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Корейские числительные - Уровень 1'),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Экран первого уровня',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Назад к выбору уровня'),
            ),
          ],
        ),
      ),
    );
  }
}