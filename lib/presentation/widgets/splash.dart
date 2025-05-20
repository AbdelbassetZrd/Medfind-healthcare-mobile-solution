import 'package:flutter/material.dart';
import 'dart:async';
import 'package:medifind/static/color.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Simulate a delay then navigate
    Timer(Duration(seconds: 1), () {
      Navigator.pushReplacementNamed(context, '/home'); // change to your route
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.color1, AppColor.color5],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
            child: Text("MediFind",
                style: TextStyle(
                    fontFamily: "Gilroy-Bold",
                    fontSize: 30,
                    color: AppColor.color6))),
      ),
    );
  }
}
