import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/provider/mcq_provider.dart';
import 'package:quizapp/provider/progress_provider.dart';
import 'package:quizapp/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => McqProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart MCQ App',
        home: const HomeScreen(),
      ),
    );
  }
}
