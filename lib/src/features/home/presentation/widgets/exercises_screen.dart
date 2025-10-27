import 'package:flutter/material.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/exercise_card.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Substituir por dados reais
    final exercises = [
      {'title': 'Respiração Profunda', 'duration': '5 min', 'icon': Icons.self_improvement_outlined},
      {'title': 'Meditação Guiada', 'duration': '10 min', 'icon': Icons.headset_outlined},
      {'title': 'Relaxamento Muscular', 'duration': '15 min', 'icon': Icons.accessibility_new_outlined},
    ];

    return ListView.builder(
      itemCount: exercises.length,
      itemBuilder: (context, index) {
        final exercise = exercises[index];
        return ExerciseCard(
          title: exercise['title'] as String,
          duration: exercise['duration'] as String,
          icon: exercise['icon'] as IconData,
        );
      },
    );
  }
}
