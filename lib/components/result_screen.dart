import "package:flutter/material.dart";
import "package:quiz_app/assets/question.dart";
import "package:quiz_app/assets/questions.dart";
import "package:quiz_app/assets/answer.dart";
import "package:quiz_app/assets/answered_question.dart";

class ResultScreen extends StatelessWidget {
  ResultScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });
  List<String> chosenAnswers;
  void Function() onRestart;

  String getCorrectAnswer(List<Answer> answers) {
    for (int i = 0; i < answers.length; i++) {
      if (answers[i].correct) return answers[i].answer;
    }

    return "";
  }

  List<AnsweredQuestion> mergeData(
    List<Question> questions,
    List<String> answers,
  ) {
    List<AnsweredQuestion> elements = [];

    for (int i = 0; i < questions.length; i++) {
      AnsweredQuestion answered = AnsweredQuestion(
        questions[i].question,
        answers[i],
        getCorrectAnswer(questions[i].answers),
      );

      elements.add(answered);
    }

    return elements;
  }

  @override
  Widget build(ctx) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...mergeData(questions, chosenAnswers).map((elem) {
              return Column(
                children: [
                  Text(elem.question),
                  Text("Corretta: ${elem.correct}"),
                  Text("Selezionato: ${elem.chosen}"),
                  SizedBox(height: 50),
                ],
              );
            }),

            FilledButton(onPressed: onRestart, child: Text("Riprova")),
          ],
        ),
      ),
    );
  }
}
