import "package:flutter/material.dart";
import "package:quiz_app/components/start_screen.dart";
import "package:quiz_app/components/quiz_screen.dart";
import "package:quiz_app/assets/questions.dart";
import "package:quiz_app/components/result_screen.dart";

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() {
    return _QuizAppState();
  }
}

class _QuizAppState extends State<QuizApp> {
  Widget? activeScreen;
  final List<String> answers = [];

  @override
  void initState() {
    activeScreen = StartScreen(switchScreen);
    super.initState();
  }

  void onRestart() {
    answers.clear();
    setState(() {
      activeScreen = QuizScreen(onSelectAnswer: selectAnswer);
    });
  }

  void selectAnswer(String answer) {
    answers.add(answer);

    print(answers.length);
    if (answers.length == questions.length) {
      setState(() {
        activeScreen = ResultScreen(
          chosenAnswers: answers,
          onRestart: onRestart,
        );
      });
    }
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen(onSelectAnswer: selectAnswer);
    });
  }

  @override
  Widget build(ctx) {
    return Center(child: activeScreen);
  }
}
