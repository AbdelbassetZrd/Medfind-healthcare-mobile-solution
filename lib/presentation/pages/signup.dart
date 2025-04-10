import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/signin.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/static/color.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _LoginState();
}

class _LoginState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: Center(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Sign up To Medifind",
                style: TextStyle(
                    color: AppColor.color6,
                    fontSize: 20,
                    fontWeight: FontWeight.w500),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Textfieldapp(
                      hint: "Enter your email adress...",
                      label: "Email Adress",
                      prefix: Icon(Icons.email),
                    ),
                    Textfieldapp(
                      hint: "Enter your password...",
                      label: "Password ",
                      prefix: Icon(Icons.lock),
                    ),
                    Textfieldapp(
                      hint: "Enter your password...",
                      label: "Confirm your password ",
                      prefix: Icon(Icons.lock),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      height: 40,
                      width: double.infinity,
                      child: Ebotton(
                        text: "Create Your Account",
                        navigation: Signup(),
                      ),
                    ),
                    Tbotton(
                      text: "I Already Have Account",
                      navigation: Signin(),
                    ),
                    Row(
                      children: const [
                        Expanded(
                          child: Divider(
                            color: AppColor.color5,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Text(
                            "OR",
                            style:
                                TextStyle(fontSize: 17, color: AppColor.color5),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColor.color5,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Orbotton(
                              iconimage: "assets/google.png",
                              text: "Sign up with Google"),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Orbotton(
                              iconimage: "assets/Facebook.png",
                              text: "Sign up with Facebook"),
                        ),
                      ],
                    ),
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
