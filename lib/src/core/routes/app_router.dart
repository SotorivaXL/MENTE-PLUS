import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mente_plus/src/features/auth/presentation/login_screen.dart';
import 'package:mente_plus/src/features/auth/presentation/register_screen.dart';
import 'package:mente_plus/src/features/home/presentation/home_screen.dart';

// TODO: Implementar lógica de redirecionamento com base na autenticação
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
  ],
);
