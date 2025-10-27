import 'package:flutter/material.dart';

class DiaryEntryCard extends StatelessWidget {
  final String date;
  final String mood;
  final String title;

  const DiaryEntryCard({super.key, required this.date, required this.mood, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.book_outlined, size: 40), // TODO: Mudar ícone com base no humor
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text('$date - Humor: $mood'),
        onTap: () {
          // TODO: Implementar visualização detalhada da entrada
        },
      ),
    );
  }
}
