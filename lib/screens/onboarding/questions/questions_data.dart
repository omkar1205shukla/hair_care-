import 'question_model.dart';

List<Question> hairQuestions = [
  Question(
    title: 'What is your hair type?',
    options: [
      Option(label: 'Straight', score: 2),
      Option(label: 'Wavy', score: 1),
      Option(label: 'Curly', score: 0),
      Option(label: 'Coily/Kinky', score: -1),
    ],
  ),
  Question(
    title: 'What is your hair texture?',
    options: [
      Option(label: 'Thick', score: 2),
      Option(label: 'Medium', score: 1),
      Option(label: 'Fine/Thin', score: -2),
    ],
  ),
  Question(
    title: 'What is your scalp type?',
    options: [
      Option(label: 'Balanced', score: 2),
      Option(label: 'Slightly oily/dry', score: 1),
      Option(label: 'Very oily/dry', score: -2),
    ],
  ),
  Question(
    title: 'What is your hair problem?',
    options: [
      Option(label: 'Hair Fall', score: -5),
      Option(label: 'White Hair', score: -5),
      Option(label: 'Dryness', score: -3),
      Option(label: 'Dandruff', score: -3),
      Option(label: 'Weak Hair', score: -4),
      Option(label: ' Split Ends', score: -2),
      Option(label: 'Bald Spots', score: -6),
      Option(label: 'Receding Hairline', score: -6),
    ],
  ),
  Question(
    title: 'What is your Lifestyle?',
    options: [
      Option(label: 'Exercise: 5-7/wk', score: 2),
      Option(label: 'Exercise: 3-4/wk', score: 1),
      Option(label: 'Exercise: 1-2/wk', score: 0),
      Option(label: 'Never', score: -2),
    ],
  ),
];
