import 'package:flutter/material.dart';

// твои экраны
import 'home_page.dart';
import 'register_page.dart';
import 'login_page.dart';
import 'courses_page.dart' hide AdminPanelPage;
import 'alphabet_screen.dart';
import 'step_korean1.dart';
import 'step_korean2.dart' hide StepKorean1Screen;
import 'step_korean3.dart';
import 'course_detail_page.dart';
import 'test_page.dart';
import 'test_choice_page.dart';
import 'test_four_choice_page.dart';
import 'splash_page.dart';
import 'letters_screen.dart';

// Импорт админ-панели
import 'admin_panel.dart';

void main() {
  runApp(const StepByKoreanApp());
}

class StepByKoreanApp extends StatelessWidget {
  const StepByKoreanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StepByKorean',
      home: const SplashPage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/register': (context) => const RegisterPage(),
        '/login': (context) => const LoginPage(),
        '/courses': (context) => const CoursesPage(),
        '/courseDetail': (context) => const CourseDetailPage(),
        '/alphabet': (context) => const AlphabetScreen(),
        '/step1': (context) => const StepKorean1Screen(),
        '/step2': (context) => const StepKorean2Screen(),
        '/step3': (context) => const StepKorean3Screen(),
        '/test': (context) => const TestPage(),
        '/testChoice': (context) => TestChoicePage(),
        '/testFourChoice': (context) => TestFourChoicePage(),
        '/lettersVowels': (context) =>
        const LettersScreen(type: LetterType.vowels),
        '/lettersConsonants': (context) =>
        const LettersScreen(type: LetterType.consonants),
        '/splash': (context) => const SplashPage(),
        '/admin': (context) => const AdminPanelPage(),
      },
    );
  }
}