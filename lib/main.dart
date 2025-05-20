import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/onboarding.dart';
import 'package:medifind/presentation/widgets/splash.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:medifind/providers/pharmacies_provider.dart';
import 'package:medifind/providers/prescription_provider.dart';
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
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => MedicinesProvider()),
          ChangeNotifierProvider(create: (context) => familleProvider()),
          ChangeNotifierProvider(
            create: (context) => PrescriptionProvider(),
          ),
          ChangeNotifierProvider(create: (context)=> pharmaciesprovider())
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (context) => SplashScreen(),
            '/home': (context) => Onboarding(), // your main screen
          },
        ));
  }
}
