import 'package:flutter/material.dart';

class NewDiaryEntryScreen extends StatefulWidget {
  const NewDiaryEntryScreen({super.key});

  @override
  State<NewDiaryEntryScreen> createState() => _NewDiaryEntryScreenState();
}

class _NewDiaryEntryScreenState extends State<NewDiaryEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  String? _selectedMood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Entrada no Diário'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (value) => (value == null || value.isEmpty) ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedMood,
                hint: const Text('Como você está se sentindo?'),
                onChanged: (value) => setState(() => _selectedMood = value),
                items: ['Feliz', 'Normal', 'Triste', 'Com raiva', 'Ansioso']
                    .map((mood) => DropdownMenuItem(value: mood, child: Text(mood)))
                    .toList(),
                validator: (value) => (value == null) ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(labelText: 'Conte o seu dia...', alignLabelWithHint: true),
                maxLines: 10,
                validator: (value) => (value == null || value.isEmpty) ? 'Campo obrigatório' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Salvar a entrada do diário
                    Navigator.pop(context);
                  }
                },
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
