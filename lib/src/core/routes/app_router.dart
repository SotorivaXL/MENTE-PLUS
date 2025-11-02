import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/features/auth/presentation/login_screen.dart';
import 'package:myapp/src/features/auth/presentation/register_screen.dart';
import 'package:myapp/src/features/home/presentation/home_screen.dart';
import 'package:myapp/src/features/chat/presentation/professionals_list_screen.dart';
import 'package:myapp/src/features/chat/presentation/professional_detail_screen.dart';
import 'package:myapp/src/features/chat/presentation/chat_room_screen.dart';
import 'package:myapp/src/features/chat/domain/professional.dart';

final GoRouter router = GoRouter(
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),
    GoRoute(
      path: '/register',
      builder: (BuildContext context, GoRouterState state) {
        return const RegisterScreen();
      },
    ),
    GoRoute(
      path: '/home',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
    ),
    // Rota para lista de profissionais
    GoRoute(
      path: '/chat/professionals',
      builder: (BuildContext context, GoRouterState state) {
        // Mock simples de profissionais para teste
        final professionals = [
          Professional(id: 'p1', name: 'Dra. Ana', title: 'Psicóloga - CRP 12345', online: true, availableSlots: ['09:00', '10:30', '14:00']),
          Professional(id: 'p2', name: 'Dr. Bruno', title: 'Psicólogo - CRP 54321', online: false, availableSlots: ['11:00', '15:30']),
        ];

        return ProfessionalsListScreen(
          professionals: professionals,
          onOpen: (id) {
            // Navega para a tela de detalhe com o id encodado
            context.push('/chat/professionals/$id');
          },
        );
      },
    ),
    // Rota para detalhe do profissional
    GoRoute(
      path: '/chat/professionals/:id',
      builder: (BuildContext context, GoRouterState state) {
        final id = state.pathParameters['id']!;
        // Para demonstração, recriamos o profissional aqui — em produção buscar do backend
        final professional = Professional(id: id, name: 'Dra. Exemplo', title: 'Psicóloga', online: true, availableSlots: ['09:00', '11:00']);
        return ProfessionalDetailScreen(
          professional: professional,
          onBook: (slot) {
            // Cria uma sala de chat fictícia e navega
            final roomId = '$id-$slot';
            context.push('/chat/room/$roomId', extra: {'professionalName': professional.name});
          },
        );
      },
    ),
    // Rota para sala de chat
    GoRoute(
      path: '/chat/room/:roomId',
      builder: (BuildContext context, GoRouterState state) {
        final roomId = state.pathParameters['roomId']!;
        final professionalName = (state.extra as Map<String, dynamic>?)?['professionalName'] as String? ?? 'Profissional';
        return ChatRoomScreen(roomId: roomId, professionalName: professionalName);
      },
    ),
  ],
);
