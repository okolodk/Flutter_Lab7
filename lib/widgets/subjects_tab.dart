import 'package:flutter/material.dart';
import '../data/subjects_data.dart';
import 'subject_card.dart';

class SubjectsTab extends StatelessWidget {
  const SubjectsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: subjectsList.length,
      itemBuilder: (context, index) {
        return SubjectCard(subject: subjectsList[index]);
      },
    ); 
  }
}
