import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/checkemail.dart';
import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/services/Authservice.dart';
import 'package:medifind/static/color.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  TextEditingController forgotcontroller = TextEditingController();

  Future<void> ForgotPassword() async {
    final forgot = forgotcontroller.text.trim();
    if (forgot.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter your email")),
      );
      return;
    }
    try {
      final response = await AuthService.forgotPassword(
        forgot: forgot,
      );
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Check your email for reset link")),
        );
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Checkemail(),
            ));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: AppColor.color1,
            leading: IconButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Signin()));
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColor.color6,
                size: 30,
              ),
            )),
        backgroundColor: AppColor.color1,
        body: Container(
          height: double.maxFinite,
          width: double.maxFinite,
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 60),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      child: Text(
                        "Forgot Password ",
                        style: TextStyle(
                            color: AppColor.color6,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      margin: EdgeInsetsDirectional.symmetric(vertical: 10),
                      child: Text(
                        "please enter your email to reset the password",
                        style: TextStyle(
                          color: AppColor.color6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Textfieldapp(
                controller: forgotcontroller,
                hint: "Enter your email adress...",
                label: "Email Adress",
                prefix: Icon(null),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 20),
                height: 40,
                width: double.infinity,
                child: Ebotton(
                    text: Text(
        "reset password",
        style: TextStyle(
            color: AppColor.color1, fontWeight: FontWeight.bold, fontSize: 17),
      ),
                    navigation: () {
                      ForgotPassword();
                    }),
              ),
            ],
          ),
        ));
  }
}
