// lib/screens/exam_list_screen.dart
import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final List<Exam> exams = [
    Exam(subject: 'Математика 1', dateTime: DateTime(2025, 1, 15, 9, 0), rooms: ['A1', 'A2']),
    Exam(subject: 'Програмирање', dateTime: DateTime(2025, 1, 17, 10, 0), rooms: ['B3']),
    Exam(subject: 'Алгоритми', dateTime: DateTime(2025, 1, 20, 12, 0), rooms: ['Lab 1']),
    Exam(subject: 'Бази на податоци', dateTime: DateTime(2025, 1, 25, 9, 30), rooms: ['C2']),
    Exam(subject: 'Електроника', dateTime: DateTime(2025, 2, 1, 8, 0), rooms: ['E5']),
    Exam(subject: 'Компјутерски мрежи', dateTime: DateTime(2025, 2, 3, 11, 0), rooms: ['C1']),
    Exam(subject: 'Оперативни системи', dateTime: DateTime(2025, 2, 6, 10, 0), rooms: ['B1']),
    Exam(subject: 'Софтверско инженерство', dateTime: DateTime(2025, 11, 19, 13, 0), rooms: ['A3']),
    Exam(subject: 'Вештачка интелигенција', dateTime: DateTime(2025, 2, 15, 9, 0), rooms: ['Lab 2']),
    Exam(subject: 'Мобилни апликации', dateTime: DateTime(2025, 2, 20, 10, 30), rooms: ['C4']),
  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 225113'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.lightGreen, Colors.lightGreenAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: exams.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,        
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.8,    
          ),
          itemBuilder: (context, index) {
            return ExamCard(exam: exams[index]);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.school),
        label: Text('Вкупно: ${exams.length}'),
      ),
    );
  }
}
