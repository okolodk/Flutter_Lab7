import 'package:flutter/material.dart';
import '../widgets/profile_tab.dart';
import '../widgets/subjects_tab.dart';
import '../widgets/grades_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.name,
    required this.surname,
  });

  final String name;
  final String surname;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      ProfileTab(
        name: widget.name,
        surname: widget.surname,
      ),
      const SubjectsTab(),
      const GradesTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Личный кабинет',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        selectedItemColor: Colors.deepPurple,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Профиль',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Дисциплины',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Успеваемость',
          ),
        ],
      ),
    );
  }
}
