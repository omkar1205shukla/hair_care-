import 'package:flutter/material.dart';
import 'package:hair_care/widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            // Company Logo
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'lib/assets/logo.png',
                height: 120,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 40),

            // Title
            Text(
              'Welcome to HairCare+',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Subtitle
            Text(
              'Let\'s discover the best routine for your hair health.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            // Custom Button
            CustomButton(
              text: 'Take the Hair Health Quiz',
              onPressed: () {
                Navigator.pushNamed(context, '/hair-profile');
              },
            ),
          ],
        ),
      ),
    );
  }
}
