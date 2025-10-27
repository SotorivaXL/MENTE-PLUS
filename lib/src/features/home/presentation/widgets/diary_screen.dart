import 'package:flutter/material.dart';
import 'package:mente_plus/src/features/home/presentation/widgets/diary_entry_card.dart';

class DiaryScreen extends StatelessWidget {
  const DiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Substituir por dados reais
    final entries = [
      {'date': '20/07/2024', 'mood': 'Feliz', 'title': 'Um ótimo dia!'},
      {'date': '19/07/2024', 'mood': 'Normal', 'title': 'Reunião de trabalho'},
      {'date': '18/07/2024', 'mood': 'Triste', 'title': 'Um dia difícil'},
    ];

    return ListView.builder(
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return DiaryEntryCard(
          date: entry['date']!,
          mood: entry['mood']!,
          title: entry['title']!,
        );
      },
    );
  }
}
