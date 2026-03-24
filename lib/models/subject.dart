class Subject {
  const Subject ({
    required this.id,
    required this.name,
    required this.professor,
    required this.credits,
    required this.currentGrade,
    required this.description,
  });

  final String id;
  final String name;
  final String professor;
  final int credits;
  final String  currentGrade;
  final String description;
}