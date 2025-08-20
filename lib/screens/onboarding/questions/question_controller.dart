import 'question_model.dart';

class QuestionController {
  final List<Question> questions;
  int currentIndex = 0;
  Map<int, int> selectedScores = {};

  QuestionController({required this.questions});

  Question get currentQuestion => questions[currentIndex];

  bool get isLastQuestion => currentIndex == questions.length - 1;

  int get totalScore => selectedScores.values.fold(0, (a, b) => a + b);

  void nextQuestion() {
    if (!isLastQuestion) currentIndex++;
  }

  void selectOption(int score) {
    selectedScores[currentIndex] = score;
  }
}
