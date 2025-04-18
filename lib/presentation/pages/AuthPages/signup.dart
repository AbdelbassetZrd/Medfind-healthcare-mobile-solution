import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/services/Authservice.dart';
import 'package:medifind/static/color.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _LoginState();
}

class _LoginState extends State<Signup> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  bool isloading = false;

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  Future<void> SignUp() async {
    final email = emailcontroller.text.trim();
    final password = passwordcontroller.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Email and password can't be empty")),
      );
      return;
    }
    try {
      final response = await AuthService.signUp(
        email: email,
        password: password,
      );
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign up successful")),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => NavigationBarExample()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Sign up failed : ${response.body}")));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => NavigationBarExample()),
        );
      }
    } catch (e) {
      print("Error: $e");
    }
  }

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
                      controller: emailcontroller,
                      hint: "Enter your email adress...",
                      label: "Email Adress",
                      prefix: Icon(Icons.email),
                    ),
                    Textfieldapp(
                      controller: passwordcontroller,
                      hint: "Enter your password...",
                      label: "Password ",
                      prefix: Icon(Icons.lock),
                    ),
                    Textfieldapp(
                      controller: passwordcontroller,
                      hint: "Enter your password...",
                      label: "Confirm your password ",
                      prefix: Icon(Icons.lock),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      height: 40,
                      width: double.infinity,
                      child: Ebotton(
                          text: Text(
                            "Sign up",
                            style: TextStyle(
                                color: AppColor.color1,
                                fontWeight: FontWeight.bold,
                                fontSize: 17),
                          ),
                          navigation: () {
                            SignUp();
                          }),
                    ),
                    Tbotton(
                      text: "I Already Have Account",
                      navigation: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Signin(),
                            ));
                      },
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
                              navigation: () {},
                              iconimage: "assets/google.png",
                              text: "Sign up with Google"),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Orbotton(
                              navigation: () {},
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
