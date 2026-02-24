import 'package:flutter/material.dart';
import 'package:resq_me/home_shell.dart';
import 'package:resq_me/onboarding_page.dart';
import 'package:resq_me/create_account_page.dart';
import 'package:resq_me/settings_page.dart';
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
      home: HomeShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}
