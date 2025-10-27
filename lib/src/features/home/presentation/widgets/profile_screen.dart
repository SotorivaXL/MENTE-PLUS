import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildProfileHeader(context),
        const SizedBox(height: 24),
        _buildStatsSection(context),
        const SizedBox(height: 24),
        _buildSettingsSection(context),
        const SizedBox(height: 48),
        ElevatedButton.icon(
          onPressed: () => context.go('/'), // TODO: Implementar logout real
          icon: const Icon(Icons.logout),
          label: const Text('Sair'),
          style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.error),
        ),
      ],
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
        const SizedBox(height: 16),
        Text('Nome do Usuário', style: theme.textTheme.headlineSmall), // TODO: Nome real
        Text('usuario@email.com', style: theme.textTheme.bodyMedium), // TODO: E-mail real
      ],
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    // TODO: Implementar com dados reais
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Estatísticas', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        const Card(
          child: ListTile(
            leading: Icon(Icons.sentiment_satisfied_alt_outlined),
            title: Text('Humor predominante'),
            subtitle: Text('Feliz'),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.edit_note_outlined),
            title: Text('Entradas no diário'),
            subtitle: Text('15'),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Configurações', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Modo Escuro'),
          value: false, // TODO: Lógica para trocar tema
          onChanged: (value) {},
          secondary: const Icon(Icons.dark_mode_outlined),
        ),
        SwitchListTile(
          title: const Text('Notificações'),
          value: true, // TODO: Lógica para notificações
          onChanged: (value) {},
          secondary: const Icon(Icons.notifications_active_outlined),
        ),
      ],
    );
  }
}
