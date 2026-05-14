import 'package:flutter/material.dart';

class TestFourChoicePage extends StatefulWidget {
  // matches the 4 big option test (e.g., numbers/names)
  @override
  State<TestFourChoicePage> createState() => _TestFourChoicePageState();
}

class _TestFourChoicePageState extends State<TestFourChoicePage> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F8FA),
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        title: Text('Тесты'),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Column(
            children: [
              Text('Выберите правильное название числительных', style: TextStyle(fontSize: 16)),
              SizedBox(height: 18),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  children: List.generate(4, (i) {
                    final labels = ['하나', '여섯', '열셋', '넷'];
                    return GestureDetector(
                      onTap: () => setState(() => selectedIndex = i),
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedIndex == i ? Color(0xFFEDEAFB) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: selectedIndex == i ? Color(0xFF4B55D2) : Colors.grey.shade300, width: selectedIndex == i ? 2 : 1),
                        ),
                        child: Center(child: Text(labels[i], style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold))),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedIndex != null ? () {
                    // show result dialog
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('Результат'),
                        content: Text(selectedIndex == 0 ? 'Правильно!' : 'Неправильно, попробуйте ещё.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: Text('OK')),
                        ],
                      ),
                    );
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedIndex != null ? Color(0xFF4B55D2) : Colors.grey.shade300,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Готово', style: TextStyle(color: selectedIndex != null ? Colors.white : Colors.black38)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
