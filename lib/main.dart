import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/onboarding.dart';

void main() {
  runApp(const MedifindApp());
}

class MedifindApp extends StatelessWidget {
  const MedifindApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  Onboarding(),
    );
  }
}
