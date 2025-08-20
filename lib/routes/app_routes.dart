import 'package:flutter/material.dart';
import 'package:hair_care/screens/onboarding/hair_profile_screen.dart';
import 'package:hair_care/screens/onboarding/welcome_screen.dart';

import '../screens/onboarding/questions/question_screen.dart';

class AppRoutes {
  static const String welcome = '/';
  static const String hairProfile = '/hair-profile';
  static const String quiz = '/quiz';
  static const String quizResult = '/quiz-result';

  static final routes = <String, WidgetBuilder>{
    welcome: (context) => const WelcomeScreen(),
    hairProfile: (context) => const HairProfileScreen(),
    quiz: (context) => const QuestionScreen(),
    // quizResult: (context) => ResultScreen(),
  };
}
