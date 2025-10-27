import 'package:flutter/material.dart';
import 'package:mente+/src/core/routes/app_router.dart';
import 'package:mente+/src/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mente Plus',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // TODO: Implementar seletor de tema
      routerConfig: router,
    );
  }
}
