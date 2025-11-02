import 'package:flutter/material.dart';

// ChatSummaryCard: widget único e corrigido para conversa mock com IA local.
class ChatSummaryCard extends StatefulWidget {
  final VoidCallback onNavigateToExercises;

  const ChatSummaryCard({super.key, required this.onNavigateToExercises});

  @override
  State<ChatSummaryCard> createState() => _ChatSummaryCardState();
}

class _ChatSummaryCardState extends State<ChatSummaryCard> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: 'Olá! Como foi seu dia hoje?',
      fromUser: false,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, fromUser: true));
    });
    _controller.clear();
    _scrollToBottom();

    // Simula processamento/IA local
    Future.delayed(const Duration(milliseconds: 700), () {
      final response = _generateAiResponse(text);
      setState(() {
        _messages.add(_ChatMessage(text: response, fromUser: false, isSuggestion: true));
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _generateAiResponse(String userText) {
    final lower = userText.toLowerCase();

    final needsProfessionalKeywords = [
      'suic', 'machuc', 'cort', 'desesper', 'não aguent', 'morrer', 'autoestima muito baixa', 'ataque de pânico', 'pânico', 'ideação'
    ];
    final anxiousKeywords = ['ansio', 'ansiedade', 'preocup', 'tenso', 'nervos'];
    final sadKeywords = ['trist', 'deprim', 'tristeza', 'chorei', 'triste'];

    final suggestsProfessional = needsProfessionalKeywords.any((k) => lower.contains(k));
    final suggestsAnxiety = anxiousKeywords.any((k) => lower.contains(k));
    final suggestsSad = sadKeywords.any((k) => lower.contains(k));

    final suggestions = <String>[];
    if (suggestsAnxiety) {
      suggestions.addAll(['Meditação Guiada (10 min)', 'Respiração Profunda (5 min)']);
    }
    if (suggestsSad) {
      suggestions.add('Relaxamento Muscular (15 min)');
      if (!suggestions.contains('Respiração Profunda (5 min)')) suggestions.add('Respiração Profunda (5 min)');
    }
    if (!suggestsAnxiety && !suggestsSad && !suggestsProfessional) {
      suggestions.addAll(['Respiração Profunda (5 min)', 'Meditação Guiada (10 min)']);
    }

    final buffer = StringBuffer();
    if (suggestsProfessional) {
      buffer.writeln('Pelo que você escreveu, pode ser importante procurar ajuda especializada. Posso te conectar com profissionais disponíveis ou você pode agendar uma conversa com uma psicóloga.');
    } else {
      buffer.writeln('Obrigado por compartilhar. Com base no que você contou, recomendo os seguintes exercícios:');
      for (var s in suggestions) buffer.writeln('- $s');
      buffer.writeln('\nQuer que eu abra a lista de exercícios para começar?');
    }

    return buffer.toString().trim();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: SizedBox(
        height: 320,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Seu resumo de hoje', style: Theme.of(context).textTheme.titleMedium),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final m = _messages[index];
                    return Align(
                      alignment: m.fromUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: m.fromUser ? Theme.of(context).colorScheme.primary : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.text, style: TextStyle(color: m.fromUser ? Colors.white : Colors.black)),
                            if (m.isSuggestion && !m.fromUser)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    ElevatedButton(
                                      onPressed: widget.onNavigateToExercises,
                                      child: const Text('Ver exercícios'),
                                    ),
                                    OutlinedButton(
                                      onPressed: () {
                                        // Navegar para profissionais (pode ser ajustado para onNavigate(1))
                                        widget.onNavigateToExercises.call();
                                      },
                                      child: const Text('Falar com profissional'),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      decoration: const InputDecoration(hintText: 'Descreva como foi seu dia...'),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  IconButton(onPressed: _send, icon: const Icon(Icons.send))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool fromUser;
  final bool isSuggestion;
  _ChatMessage({required this.text, required this.fromUser, this.isSuggestion = false});
}
