import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Главный экран — точно по прототипам:
/// - фон #0E136A
/// - круглый логотип (K в три тонкие полоски)
/// - подпись "Step by Korean A.K" (Ysabeau)
/// - белая кнопка "Начать" (ведёт на /test)
/// - кнопка "Зарегистрироваться" (ведёт на /register)
/// - плавная анимация появления логотипа и кнопок
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _buttonsController;
  late final Animation<double> _logoAnim;
  late final Animation<double> _buttonsAnim;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _buttonsController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

    _logoAnim = CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack);
    _buttonsAnim = CurvedAnimation(parent: _buttonsController, curve: Curves.easeOut);

    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 420), () => _buttonsController.forward());
  }

  @override
  void dispose() {
    _logoController.dispose();
    _buttonsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    // precise spacing similar to prototype
    final horizontalPadding = w * 0.08;
    final topSpace = h * 0.08;
    final circleSize = w * 0.26; // ~130 on typical phone width
    final stripeWidthFactor = 0.52;
    final stripeGapFactor = 0.12;

    return Scaffold(
      backgroundColor: const Color(0xFF0E136A),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            children: [
              SizedBox(height: topSpace),
              // logo block
              ScaleTransition(
                scale: _logoAnim,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: const BoxDecoration(color: Color(0xFF8E0C42), shape: BoxShape.circle),
                      child: Center(
                        child: LayoutBuilder(builder: (ctx, c) {
                          final stripeW = c.maxWidth * stripeWidthFactor;
                          final stripeH = (c.maxWidth * 0.18) / 6; // thin stripes
                          final gap = c.maxHeight * stripeGapFactor;
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(width: stripeW, height: stripeH, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(stripeH / 2))),
                              SizedBox(height: gap),
                              Container(width: stripeW, height: stripeH, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(stripeH / 2))),
                              SizedBox(height: gap),
                              Container(width: stripeW, height: stripeH, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(stripeH / 2))),
                            ],
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: h * 0.02),
                    Text(
                      'Step by Korean A.K',
                      style: GoogleFonts.getFont('Ysabeau', textStyle: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),

              SizedBox(height: h * 0.06),

              // buttons block
              FadeTransition(
                opacity: _buttonsAnim,
                child: Column(
                  children: [
                    // Начать (белая, длиннее)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/test'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF0E136A),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 6,
                        ),
                        child: Text('Начать', style: GoogleFonts.getFont('Ysabeau', textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700))),
                      ),
                    ),

                    SizedBox(height: h * 0.02),

                    // Зарегистрироваться (акцент, без обводки, белый текст)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/register'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8E0C42),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 3,
                        ),
                        child: Text('Зарегистрироваться', style: GoogleFonts.getFont('Ysabeau', textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                      ),
                    ),
                  ],
                ),              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
