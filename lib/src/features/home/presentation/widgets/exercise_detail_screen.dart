import 'package:flutter/material.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final String title;
  final String duration;

  const ExerciseDetailScreen({super.key, required this.title, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Duração: $duration', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 24),
            Text(
              'Instruções do exercício aqui...', // TODO: Adicionar instruções reais
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () { 
                  // TODO: Iniciar/parar o exercício
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Começar'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
