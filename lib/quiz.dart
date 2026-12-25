import 'package:advanced_basics/models/questions.dart';
import 'package:advanced_basics/questions_screen.dart';
import 'package:advanced_basics/results_screen.dart';
import 'package:advanced_basics/start_screen.dart';
import 'package:material_ui/material_ui.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';
  Widget? activeWidget;

  void switchScreen(String screen) {
    setState(() {
      activeScreen = screen;
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (activeScreen == 'start-screen') {
      activeWidget = StartScreen(() => switchScreen('questions-screen'));
    } else if (activeScreen == 'questions-screen') {
      activeWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    } else if (activeScreen == 'results-screen') {
      activeWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: () {
          selectedAnswers = [];
          switchScreen('start-screen');
        },
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.amber],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: activeWidget,
        ),
      ),
    );
  }
}
