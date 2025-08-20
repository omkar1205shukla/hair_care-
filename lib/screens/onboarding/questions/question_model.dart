class Option {
  final String label;
  final int score;

  Option({required this.label, required this.score});
}

class Question {
  final String title;
  final List<Option> options;

  Question({required this.title, required this.options});
}
