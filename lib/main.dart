import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/onboarding.dart';

void main() {
  runApp(
    MedifindApp(),
  );
}

class MedifindApp extends StatelessWidget {
  const MedifindApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Onboarding(),
    );
  }
}
