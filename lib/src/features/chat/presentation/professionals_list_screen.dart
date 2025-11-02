import 'package:flutter/material.dart';
import 'package:myapp/src/features/chat/domain/professional.dart';

class ProfessionalsListScreen extends StatelessWidget {
  final List<Professional> professionals;
  final void Function(String id) onOpen;

  const ProfessionalsListScreen({super.key, required this.professionals, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profissionais')),
      body: ListView.builder(
        itemCount: professionals.length,
        itemBuilder: (context, index) {
          final p = professionals[index];
          return ListTile(
            leading: CircleAvatar(child: Text(p.name[0])),
            title: Text(p.name),
            subtitle: Text(p.title),
            trailing: p.online ? const Icon(Icons.circle, color: Colors.green, size: 12) : null,
            onTap: () => onOpen(p.id),
          );
        },
      ),
    );
  }
}
