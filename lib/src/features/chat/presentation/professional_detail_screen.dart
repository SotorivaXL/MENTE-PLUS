import 'package:flutter/material.dart';
import 'package:myapp/src/features/chat/domain/professional.dart';

class ProfessionalDetailScreen extends StatelessWidget {
  final Professional professional;
  final void Function(String slot) onBook;

  const ProfessionalDetailScreen({super.key, required this.professional, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(professional.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(professional.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Status: '),
                professional.online ? const Text('Online', style: TextStyle(color: Colors.green)) : const Text('Offline'),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Horários disponíveis', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: professional.availableSlots.length,
                itemBuilder: (context, index) {
                  final slot = professional.availableSlots[index];
                  return ListTile(
                    title: Text(slot),
                    trailing: ElevatedButton(
                      onPressed: () => onBook(slot),
                      child: const Text('Agendar'),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
