import 'package:flutter/material.dart';
import 'api_service.dart'; // правильный импорт

class VowelsScreen extends StatelessWidget {
  const VowelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Гласные')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: ApiService().getAlphabet(type: 'vowel'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Ошибка загрузки: ${snapshot.error}'));
          }
          final vowels = snapshot.data ?? [];
          if (vowels.isEmpty) {
            return const Center(child: Text('Нет данных'));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemCount: vowels.length,
            itemBuilder: (context, index) {
              final item = vowels[index];
              return Card(
                color: Color(int.parse(item['color']?.replaceFirst('#', '0xFF') ?? '0xFFFFFFFF')),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item['letter'] ?? '',
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                      Text(item['pronunciation'] ?? ''),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}