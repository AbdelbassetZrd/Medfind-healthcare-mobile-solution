import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/onboarding.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MedifindApp(),
  );
}

class MedifindApp extends StatelessWidget {
  const MedifindApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=> MedicinesProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Onboarding(),
      ),
    );
  }
}
