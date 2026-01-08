import "package:flutter/material.dart";
import "package:quiz_app/components/start_screen.dart";
import "package:quiz_app/components/quiz_screen.dart";

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() {
    return _QuizAppState();
  }
}

class _QuizAppState extends State<QuizApp> {
  Widget? activeScreen;

  @override
  void initState() {
    activeScreen = StartScreen(switchScreen);
    super.initState();
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen();
    });
  }

  @override
  Widget build(ctx) {
    return Center(child: activeScreen);
  }
}
