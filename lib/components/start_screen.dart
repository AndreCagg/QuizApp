import "package:flutter/material.dart";

class StartScreen extends StatelessWidget {
  const StartScreen(this.fn, {super.key});
  final void Function() fn;

  @override
  Widget build(ctx) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [FilledButton(onPressed: fn, child: Text("Tenta il quiz"))],
    );
  }
}
