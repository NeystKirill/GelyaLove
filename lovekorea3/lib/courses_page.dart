import 'package:flutter/material.dart';
import 'admin_login.dart'; // <--- добавлен импорт

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final String userName =
    (args is String && args.isNotEmpty) ? args : 'друг';

    return Scaffold(
      backgroundColor: const Color(0xFFD5D5E7),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ===== ВЕРХ (С КНОПКОЙ АДМИНКИ) =====
            Padding(
              padding: const EdgeInsets.all(20),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1C258B),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          'K',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Привет, $userName!',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Начнём обучение?',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // КНОПКА АДМИН-ПАНЕЛИ (теперь ведёт на страницу логина)
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminLoginPage()),
                        );
                      },
                      icon: const Icon(
                        Icons.admin_panel_settings_rounded,
                        color: Color(0xFF1C258B),
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ===== БЕЛЫЙ БЛОК =====
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Все курсы',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          children: [
                            _courseCard(
                              level: '○ Уровень',
                              title: 'Корейский алфавит',
                              subtitle: 'с нуля',
                              color: const Color(0xFFFFEB99),
                            ),
                            _courseCard(
                              level: '1 Уровень',
                              title: 'Step by Korean A.K 1',
                              subtitle: 'Числительные',
                              color: const Color(0xFFDDCCE8),
                            ),
                            _courseCard(
                              level: '2 Уровень',
                              title: 'Step by Korean A.K 2',
                              subtitle: 'Базовые слова',
                              color: const Color(0xFF99B9FF),
                            ),
                            _courseCard(
                              level: '3 Уровень',
                              title: 'Step by Korean A.K 3',
                              subtitle: 'Простые фразы',
                              color: const Color(0xFF99DFFF),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= КАРТОЧКА =================

  Widget _courseCard({
    required String level,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        if (title == 'Корейский алфавит') {
          Navigator.pushNamed(context, '/alphabet');
        } else if (title == 'Step by Korean A.K 1') {
          Navigator.pushNamed(context, '/step1');
        } else if (title == 'Step by Korean A.K 2') {
          Navigator.pushNamed(context, '/step2');
        } else if (title == 'Step by Korean A.K 3') {
          Navigator.pushNamed(context, '/step3');
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Center(
                child: Text(
                  level == '○ Уровень' ? '○' : level.split(' ')[0],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                    softWrap: true,
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                      softWrap: true,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black45),
          ],
        ),
      ),
    );
  }
}