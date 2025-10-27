import 'package:flutter/material.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/exercise_detail_screen.dart';

class ExerciseCard extends StatelessWidget {
  final String title;
  final String duration;
  final IconData icon;

  const ExerciseCard({super.key, required this.title, required this.duration, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text('Duração: $duration'),
        trailing: const Icon(Icons.play_circle_outline),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ExerciseDetailScreen(title: title, duration: duration),
            ),
          );
        },
      ),
    );
  }
}
