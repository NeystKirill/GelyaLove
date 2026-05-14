import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultPage extends StatelessWidget {
  final bool isCorrect;
  const ResultPage({super.key, required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E136A),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context))),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(isCorrect ? Icons.check_circle : Icons.cancel, color: isCorrect ? Colors.greenAccent : Colors.redAccent, size: 120),
              const SizedBox(height: 20),
              Text(isCorrect ? '🎉 Ты справился!' : 'Упс, попробуй ещё', style: GoogleFonts.getFont('Ysabeau', textStyle: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700))),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF0E136A), padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 36), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                child: Text('На главную', style: GoogleFonts.getFont('Ysabeau', textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
              )
            ],
          ),
        ),
      ),
    );
  }
}
