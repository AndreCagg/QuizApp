import 'package:flutter/material.dart';
import "package:quiz_app/components/quiz_app.dart";

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 252, 251, 244),
        body: Center(child: QuizApp()),
      ),
    ),
  );
}
