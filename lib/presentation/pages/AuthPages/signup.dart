import 'package:flutter/material.dart';
import 'package:medifind/models/user.dart';
import 'package:medifind/presentation/pages/AuthPages/checkemail.dart';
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
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isloading = false;

  void _signUpUser() async {
    setState(() {
      isloading = true;
    });

    try {
      final user = User(
        firstname: firstnameController.text.trim(),
        lastname: lastnameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        passwordConfirm: confirmPasswordController.text.trim(),
      );

      final authService = AuthService();
      final success = await authService.signupAndSendOtp(
        user,
        phone: '0000000000',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Signup successful' : 'Signup failed'),
        ),
      );

      if (success) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Checkemail(email: emailController.text, isForPasswordReset: false),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Something went wrong!')),
      );
    } finally {
      if (mounted) {
        setState(() {
          isloading = false;
        });
      }
    }
  }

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
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                SizedBox(
                  height: screenHeight * 0.1,
                  child: Text(
                    "Sign up To Medifind",
                    style: TextStyle(
                        color: AppColor.color6,
                        fontSize: 20,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Textfieldapp(
                            width: screenWidth * 0.5 - 30,
                            controller: firstnameController,
                            hint: "First Name..",
                            label: "First Name ",
                            prefix: Icon(Icons.person),
                          ),
                          Textfieldapp(
                            width: screenWidth * 0.5 - 30,
                            controller: lastnameController,
                            hint: "Last Name..",
                            label: "Last Adress",
                            prefix: Icon(Icons.person),
                          ),
                        ],
                      ),
                      Textfieldapp(
                        width: double.infinity,
                        controller: emailController,
                        hint: "Enter your email adress...",
                        label: "Email Adress",
                        prefix: Icon(Icons.email),
                      ),
                      Textfieldapp(
                        isPassword: true,
                        width: double.infinity,
                        controller: passwordController,
                        hint: "Enter your password...",
                        label: "Password ",
                        prefix: Icon(Icons.lock),
                      ),
                      Textfieldapp(
                        isPassword: true,
                        width: double.infinity,
                        controller: confirmPasswordController,
                        hint: "Enter your password...",
                        label: "Confirm your password ",
                        prefix: Icon(Icons.lock),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 20),
                        height: 40,
                        width: double.infinity,
                        child: isloading
                            ? Center(
                                child: CircularProgressIndicator(
                                color: Colors.white,
                              ))
                            : Ebotton(
                                text: Text(
                                  "Sign up",
                                  style: TextStyle(
                                    color: AppColor.color1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                                navigation: _signUpUser,
                              ),
                      ),
                      Tbotton(
                        color: AppColor.color5,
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
                              style: TextStyle(
                                  fontSize: 17, color: AppColor.color5),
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
      ),
    );
  }
}
