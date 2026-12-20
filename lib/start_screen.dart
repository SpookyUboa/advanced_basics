import 'package:material_ui/material_ui.dart';

class StartScreen extends StatelessWidget {
  const new(this.startQuiz, {
    super.key,
  });

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Opacity(
            opacity: 0.4,
            child: Image.asset(
              'assets/images/quiz-logo.png',
              width: 400,
            ),
          ),
          SizedBox(
            height: 40,
          ),
          OutlinedButton.icon(
            icon: const Icon(
               Icons.abc_outlined
            ),
            label: Text(
              'Start quiz',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white),
            ),
            onPressed: startQuiz,
          ),
        ],
      ),
    );
  }
}
