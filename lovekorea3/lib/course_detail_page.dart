import 'package:flutter/material.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    final title = ModalRoute.of(context)?.settings.arguments as String?;
    return Scaffold(
      appBar: AppBar(title: Text(title ?? 'Детали курса')),
      body: Center(child: Text('Детали курса: ${title ?? '-'}')),
    );
  }
}
