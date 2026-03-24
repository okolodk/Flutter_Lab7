import 'package:flutter/material.dart';
import '../data/subjects_data.dart';

class GradesTab extends StatelessWidget {
  const GradesTab({super.key});

  int get _totalCredits => subjectsList.fold(0, (sum, s) => sum + s.credits);

  double get _averageCredits => _totalCredits / subjectsList.length;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          
          Card(
            color: Colors.deepPurple,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _summaryItem(
                    'Всего баллов',
                    '$_totalCredits',
                    Colors.white,
                  ),
                  _summaryItem(
                    'Средний балл',
                    _averageCredits.toStringAsFixed(1),
                    Colors.amber,
                  ),
                  _summaryItem(
                    'Дисциплин',
                    '${subjectsList.length}',
                    Colors.white,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Список оценок
          ...subjectsList.map(
            (subject) => Card(
              margin: EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(
                  subject.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(subject.professor),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      subject.currentGrade,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _gradeColor(subject.currentGrade),
                      ),
                    ),
                    Text(
                      '${subject.credits} б.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Color _gradeColor(String grade) {
    switch (grade) {
      case 'Отлично':
        return Colors.green;
      case 'Хорошо':
        return Colors.blue;
      case 'Удовлетворительно':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }
}
