import 'package:flutter/material.dart';
import 'package:resq_me/onboarding_page.dart';
import 'package:resq_me/create_account_page.dart';
void main() {
  runApp(const ResQMe());
}

class ResQMe extends StatelessWidget {
  const ResQMe({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ResQMe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white70),
      ),
      home: OnboardingPage(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/onboarding': (context) => OnboardingPage(),
        '/create-account': (context) => CreateAccountPage(),
      },
    );
  }
}
