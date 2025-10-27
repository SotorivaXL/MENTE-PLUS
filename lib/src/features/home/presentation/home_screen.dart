import 'package:flutter/material.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/diary_screen.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/exercises_screen.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/home_tab.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/new_diary_entry_screen.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
      HomeTab(onNavigate: _onItemTapped),
      const DiaryScreen(),
      const ExercisesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mente Plus'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_outlined))
        ],
      ),
      body: widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Início', activeIcon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Diário', activeIcon: Icon(Icons.book)),
          BottomNavigationBarItem(icon: Icon(Icons.self_improvement_outlined), label: 'Exercícios', activeIcon: Icon(Icons.self_improvement)),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil', activeIcon: Icon(Icons.person)),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NewDiaryEntryScreen()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
