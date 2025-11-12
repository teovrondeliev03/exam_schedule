// lib/widgets/exam_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    final dateStr = DateFormat('dd.MM.yyyy').format(exam.dateTime);
    final timeStr = DateFormat('HH:mm').format(exam.dateTime);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
        );
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.all(8),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isPast
                  ? [Colors.grey.shade200, Colors.grey.shade100]
                  : [Colors.blue.shade400, Colors.lightBlue.shade200],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: icon + subject
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.lightGreenAccent,
                    child: Icon(
                      isPast ? Icons.check : Icons.school,
                      color: isPast ? Colors.green : Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exam.subject,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        shadows: [Shadow(color: Colors.black26, blurRadius: 2)],
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Date/time
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 14, color: Colors.black26),
                  const SizedBox(width: 6),
                  Text(dateStr, style: const TextStyle(color: Colors.black26, fontSize: 13)),
                  const SizedBox(width: 8),
                  const Icon(Icons.access_time, size: 14, color: Colors.black26),
                  const SizedBox(width: 6),
                  Text(timeStr, style: const TextStyle(color: Colors.black26, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 6),
              // Rooms
              Row(
                children: [
                  const Icon(Icons.room, size: 14, color: Colors.black26),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: const TextStyle(color: Colors.black26, fontSize: 13),
                      overflow: TextOverflow.ellipsis,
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
