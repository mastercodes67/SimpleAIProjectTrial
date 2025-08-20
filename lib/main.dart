import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/chat_screen.dart';
import 'theme/app_theme.dart';
import 'models/legal_qa.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hukuki AI Asistan',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        if (settings.name == '/chat') {
          final LegalQuestion? question = settings.arguments as LegalQuestion?;
          return MaterialPageRoute(
            builder: (context) => ChatScreen(initialQuestion: question),
          );
        }
        return null;
      },
    );
  }
}
