import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final List<Exam> exams = [
    Exam(subject: 'Каклукус 1', dateTime: DateTime(2026, 1, 15, 9, 0), rooms: ['МФ АМФ', 'Барака 1']),
    Exam(subject: 'Програмирање на видео игри', dateTime: DateTime(2026, 1, 17, 10, 0), rooms: ['лаб 215', 'лаб 2']),
    Exam(subject: 'Алгоритми и податочни структури', dateTime: DateTime(2026, 1, 20, 12, 0), rooms: ['лаб 13']),
    Exam(subject: 'Бази на податоци', dateTime: DateTime(2026, 1, 25, 9, 30), rooms: ['117', '138']),
    Exam(subject: 'Веб програмирање', dateTime: DateTime(2026, 2, 1, 8, 0), rooms: ['117']),
    Exam(subject: 'Компјутерски мрежи', dateTime: DateTime(2026, 2, 3, 11, 0), rooms: ['лаб 3']),
    Exam(subject: 'Оперативни системи', dateTime: DateTime(2026, 2, 6, 10, 0), rooms: ['лаб 5']),
    Exam(subject: 'Софтверско инженерство', dateTime: DateTime(2026, 2, 10, 13, 0), rooms: ['лаб 14']),
    Exam(subject: 'Вештачка интелигенција', dateTime: DateTime(2026, 2, 15, 9, 0), rooms: ['лаб 2']),
    Exam(subject: 'Мобилни апликациски  системи', dateTime: DateTime(2026, 2, 20, 10, 30), rooms: ['лаб 12']),
  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 223101',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.redAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          ListView.builder(
            itemCount: exams.length,
            itemBuilder: (context, index) => ExamCard(exam: exams[index]),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton.extended(
              backgroundColor: Colors.blueAccent,
              onPressed: () {},
              label: Text('Вкупно: ${exams.length}'),
              icon: const Icon(Icons.school),
            ),
          ),
        ],
      ),
    );
  }
}
