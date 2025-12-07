import 'package:flutter/material.dart';
import 'data/questions_data.dart';
import 'models/answer.dart';
import 'models/personality.dart';
import 'screens/start_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  int questionIndex = 0;
  bool isStarted = false; // track if the test started

  // Scores for each personality
  final Map<Personality, int> scores = {
    Personality.Thinker: 0,
    Personality.Feeler: 0,
    Personality.Planner: 0,
    Personality.Adventurer: 0,
  };

  void startTest() {
    setState(() {
      isStarted = true;
      questionIndex = 0;
      scores.updateAll((key, value) => 0); // reset scores
    });
  }

  void handleAnswer(Answer answer) {
    setState(() {
      // increase score
      scores[answer.personality] = scores[answer.personality]! + 1;

      // move to next question
      questionIndex++;
    });
  }

  void restartTest() {
    setState(() {
      isStarted = false;
      questionIndex = 0;
      scores.updateAll((key, value) => 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!isStarted) {
      // Show StartScreen
      return StartScreen(onStart: startTest);
    }

    if (questionIndex >= questions.length) {
      // Show ResultScreen
      final resultPersonality = scores.entries
          .reduce((a, b) => a.value > b.value ? a : b)
          .key;

      return ResultScreen(
        resultPersonality: resultPersonality,
        onRestart: restartTest,
      );
    }

    // Show current question
    return QuestionScreen(
      question: questions[questionIndex],
      questionIndex: questionIndex,
      totalQuestions: questions.length,
      onAnswerSelected: handleAnswer,
    );
  }
}
