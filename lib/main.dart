import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'screens/today_screen.dart';
import 'theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider()..load(),
      child: const DaylistApp(),
    ),
  );
}

class DaylistApp extends StatelessWidget {
  const DaylistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'daylist',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const TodayScreen(),
    );
  }
}
