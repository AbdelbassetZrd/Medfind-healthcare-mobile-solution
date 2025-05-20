import 'package:flutter/material.dart';
import 'package:medifind/models/user.dart';
import 'package:medifind/presentation/pages/AuthPages/forgotpassword.dart';
import 'package:medifind/presentation/pages/AuthPages/signup.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/services/Authservice.dart';
import 'package:medifind/static/color.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _LoginState();
}

class _LoginState extends State<Signin> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final AuthService2 _authService = AuthService2();
  bool rememberMe = false;
  bool _isLoading = false;
  String? emailError;
  String? passwordError;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(
                  height: screenHeight * 0.2,
                  child: Text(
                    "Sign In To Medifind",
                    style: TextStyle(
                        color: AppColor.color6,
                        fontSize: 20,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Textfieldapp(
                        errorText: emailError,
                        width: double.infinity,
                        controller: emailcontroller,
                        hint: "Enter your email adress...",
                        label: "Email Adress",
                        prefix: Icon(Icons.email),
                      ),
                      Textfieldapp(
                        errorText: passwordError,
                        isPassword: true,
                        width: double.infinity,
                        controller: passwordcontroller,
                        hint: "Enter your password...",
                        label: "Password ",
                        prefix: Icon(Icons.lock),
                      ),
                      Row(
                        children: [
                          Transform.scale(
                              scale: 1,
                              child: Checkbox(
                                value: rememberMe,
                                checkColor: AppColor.color1,
                                activeColor: AppColor.color6,
                                onChanged: (value) {
                                  setState(() {
                                    rememberMe = value!;
                                  });
                                },
                              )),
                          Text(
                            "remember me for 30 days",
                            style: TextStyle(color: AppColor.color6),
                          )
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 20),
                        height: 40,
                        width: double.infinity,
                        child: _isLoading
                            ? Center(
                                child: CircularProgressIndicator(
                                    color: Colors.white))
                            : Ebotton(
                                text: Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: AppColor.color1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                                navigation: () async {
                                  setState(() {
                                    _isLoading = true;
                                    emailError = null;
                                    passwordError = null;
                                  });

                                  User2 user = User2(
                                    email: emailcontroller.text,
                                    password: passwordcontroller.text,
                                  );

                                  // Attempt to sign in and get the token
                                  String? token = await _authService.signIn(
                                    User2(
                                      email: emailcontroller.text,
                                      password: passwordcontroller.text,
                                    ),
                                  );

                                  setState(() {
                                    _isLoading = false;
                                  });

                                  if (token != null) {
                                    print("Login successful! Token: $token");

                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            NavigationBarExample(),
                                      ),
                                      (Route<dynamic> route) => false,
                                    );
                                  } else {
                                    print("Login failed");
                                    setState(() {
                                      emailError =
                                          'Incorrect email or password';
                                      passwordError =
                                          'Incorrect email or password';
                                    });
                                  }
                                },
                              ),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 20),
                        height: 40,
                        width: double.infinity,
                        child: Obotton(
                          text: "Create a new account",
                          navigation: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Signup(),
                                ));
                          },
                        ),
                      ),
                      Tbotton(
                          color: AppColor.color5,
                          text: "Forgot password",
                          navigation: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Forgotpassword(),
                                ));
                          }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
