import 'package:flutter/material.dart';
import 'package:personality_test/models/personality.dart';

class ResultScreen extends StatelessWidget {
  final Personality resultPersonality;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.resultPersonality,
    required this.onRestart,
  });

  String getMessage(Personality p) {
    switch (p) {
      case Personality.Feeler:
        return "You are a Feeler\n Empathetic, warm, and guided by emotion.";
      case Personality.Thinker:
        return "You are a Thinker\n Logical, curious, and focused on ideas.";
      case Personality.Planner:
        return "You are a Planner\n Organized, strategic, and goal-oriented.";
      case Personality.Adventurer:
        return "You are an Adventurer\n Spontaneous, bold, and always exploring.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                getMessage(resultPersonality),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: onRestart,
                child: const Text(
                  "Restart Test",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
