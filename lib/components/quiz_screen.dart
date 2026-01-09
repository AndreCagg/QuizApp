import "package:flutter/material.dart";
import "package:quiz_app/assets/questions.dart";
import "package:quiz_app/assets/question.dart";

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.onSelectAnswer});
  final void Function(String answer) onSelectAnswer;

  State<QuizScreen> createState() {
    return _QuizScreenState();
  }
}

class _QuizScreenState extends State<QuizScreen> {
  Question? submitedQuestion;
  int index = 0;

  @override
  void initState() {
    if (questions.length > 0) {
      submitedQuestion = questions[index];
    }
    super.initState();
  }

  void nextQuestion(String answer) {
    setState(() {
      widget.onSelectAnswer(answer);

      index += 1;
      if (index < questions.length) {
        submitedQuestion = questions[index];
      }
    });
  }

  @override
  Widget build(ctx) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (submitedQuestion != null) Text(submitedQuestion!.question),
        ...submitedQuestion!.answers.map((a) {
          return FilledButton(
            onPressed: () {
              nextQuestion(a.answer);
            },
            child: Text(a.answer),
          );
        }),
      ],
    );
  }
}
