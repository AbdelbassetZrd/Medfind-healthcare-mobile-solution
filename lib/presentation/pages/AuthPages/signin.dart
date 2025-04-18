import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/checkemail.dart';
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

  Future<void> SignIn() async {
    final email = emailcontroller.text.trim();
    final password = passwordcontroller.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }
    try {
      final response = await AuthService.signIn(
        email: email,
        password: password,
      );
      if (response.statusCode == 200) {
        // ✅ Auth success
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login successful")),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => NavigationBarExample()),
        );
        // You can now navigate to the HomeScreen or Dashboard
      } else {
        // ❌ Login failed
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Login failed: $e")));
    }
  }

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
                      controller: emailcontroller,
                      hint: "Enter your email adress...",
                      label: "Email Adress",
                      prefix: Icon(null),
                    ),
                    Textfieldapp(
                      controller: passwordcontroller,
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
                          text: Text(
                            "Sign In",
                            style: TextStyle(
                                color: AppColor.color1,
                                fontWeight: FontWeight.bold,
                                fontSize: 17),
                          ),
                          navigation: () {
                            SignIn();
                          }),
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
                        text: "Forgot password",
                        navigation: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Checkemail(),
                              ));
                        }),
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
