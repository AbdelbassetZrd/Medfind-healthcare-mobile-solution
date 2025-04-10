import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/navigation_bar.dart';
import 'package:medifind/presentation/pages/forgotpassword.dart';
import 'package:medifind/presentation/pages/onboarding.dart';
import 'package:medifind/presentation/pages/signup.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/static/color.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _LoginState();
}

class _LoginState extends State<Signin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: Center(
        child: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Sign In To Medifind",
                style: TextStyle(
                    color: AppColor.color6,
                    fontSize: 20,
                    fontWeight: FontWeight.w500),
              ),
              Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Textfieldapp(
                      hint: "Enter your email adress...",
                      label: "Email Adress",
                      prefix: Icon(null),
                    ),
                    Textfieldapp(
                      hint: "Enter your password...",
                      label: "Password ",
                      prefix: Icon(null),
                    ),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1,
                          child: Checkbox(
                            value: true,
                            onChanged: (value) {},
                            shape: CircleBorder(),
                            activeColor: Colors.green,
                          ),
                        ),
                        Text(
                          "remember me for 30 days",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      height: 40,
                      width: double.infinity,
                      child: Ebotton(
                        text: "Sign in",
                        navigation: NavigationBarExample(),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      height: 40,
                      width: double.infinity,
                      child: Obotton(
                        text: "Create a new account",
                        navigation: Signup(),
                      ),
                    ),
                    Tbotton(
                        text: "Forgot password", navigation: Forgotpassword()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
