import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/features/home/presentation/widgets/diary_screen.dart';
import 'package:myapp/src/features/home/presentation/widgets/exercises_screen.dart';
import 'package:myapp/src/features/home/presentation/widgets/home_tab.dart';
import 'package:myapp/src/features/home/presentation/widgets/new_diary_entry_screen.dart';
import 'package:myapp/src/features/home/presentation/widgets/profile_screen.dart';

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
      // Nova aba Profissionais - placeholder que convida a abrir a lista
      _ProfessionalsPlaceholder(),
      const DiaryScreen(),
      const ExercisesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_outlined))
        ],
      ),
      body: widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Início', activeIcon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Profissionais', activeIcon: Icon(Icons.people)),
          BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Diário', activeIcon: Icon(Icons.book)),
          BottomNavigationBarItem(icon: Icon(Icons.self_improvement_outlined), label: 'Exercícios', activeIcon: Icon(Icons.self_improvement)),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil', activeIcon: Icon(Icons.person)),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
      floatingActionButton: _selectedIndex == 2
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

class _ProfessionalsPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Converse com psicólogas online', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Encontre profissionais disponíveis e agende um horário para iniciar o chat.'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Usa go_router para navegar
                context.push('/chat/professionals');
              },
              child: const Text('Ver profissionais disponíveis'),
            ),
          ],
        ),
      ),
    );
  }
}
