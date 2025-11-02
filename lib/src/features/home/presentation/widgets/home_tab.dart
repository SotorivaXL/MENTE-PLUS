import 'package:flutter/material.dart';
import 'package:myapp/src/features/home/presentation/widgets/chat_summary_card.dart';

class HomeTab extends StatelessWidget {
  final ValueChanged<int> onNavigate;
  const HomeTab({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text('Olá, Usuário!', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text('Como você está se sentindo hoje?', style: theme.textTheme.bodyMedium),
        const SizedBox(height: 24),
        _buildMoodCard(context),
        const SizedBox(height: 24),
        Text('Acesso Rápido', style: theme.textTheme.titleMedium),
        const SizedBox(height: 16),
        _buildQuickAccessGrid(context),
      ],
    );
  }

  Widget _buildMoodCard(BuildContext context) {
    // Substituído por um widget de conversa com IA (mock local)
    return ChatSummaryCard(onNavigateToExercises: () => onNavigate(3));
  }

  Widget _buildQuickAccessGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildQuickAccessCard(context, Icons.book_outlined, 'Meu Diário', 1),
        _buildQuickAccessCard(context, Icons.self_improvement_outlined, 'Exercícios', 2),
        _buildQuickAccessCard(context, Icons.bar_chart_outlined, 'Meu Progresso', 3), // TODO: Criar tela
        _buildQuickAccessCard(context, Icons.lightbulb_outline, 'Dicas', 3),      // TODO: Criar tela
      ],
    );
  }

  Widget _buildQuickAccessCard(BuildContext context, IconData icon, String title, int index) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () => onNavigate(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
