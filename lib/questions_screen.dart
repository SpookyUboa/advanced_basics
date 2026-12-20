import 'package:material_ui/material_ui.dart';
import 'package:advanced_basics/answer_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('The question text...', style: TextStyle(color: Colors.white)),
            SizedBox(height: 30),
            AnswerButton(answerText: 'answerText', onClick: () {}),
            SizedBox(height: 10),
            AnswerButton(answerText: 'answerText', onClick: () {}),
            SizedBox(height: 10),
            AnswerButton(answerText: 'answerText', onClick: () {}),
            SizedBox(height: 10),
            AnswerButton(answerText: 'answerText', onClick: () {}),
          ],
        ),
      ),
    );
  }
}
