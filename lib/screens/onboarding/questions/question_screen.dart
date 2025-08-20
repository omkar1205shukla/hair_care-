import 'package:flutter/material.dart';

import 'question_controller.dart';
import 'question_model.dart';
import 'questions_data.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  _QuestionScreenState createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  late QuestionController controller;

  @override
  Widget build(BuildContext context) {
    final question = controller.currentQuestion;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hair Quiz'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // This part will center the question and options
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...question.options.map((option) {
                      return ListTile(
                        title: Text(option.label),
                        leading: Radio<int>(
                          value: option.score,
                          groupValue: controller
                              .selectedScores[controller.currentIndex],
                          onChanged: (_) => _onOptionTap(option),
                        ),
                        onTap: () => _onOptionTap(option),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Next button at bottom
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _handleNextPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001F54),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    controller = QuestionController(questions: hairQuestions);
  }

  void _handleNextPressed() {
    if (controller.selectedScores[controller.currentIndex] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select an option before continuing.')),
      );
    } else {
      if (controller.isLastQuestion) {
        Navigator.pushReplacementNamed(context, '/result');
      } else {
        setState(() {
          controller.nextQuestion();
        });
      }
    }
  }

  void _onOptionTap(Option option) {
    setState(() {
      controller.selectOption(option.score);
    });
  }
}
