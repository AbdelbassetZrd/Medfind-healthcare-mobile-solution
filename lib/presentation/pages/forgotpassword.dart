import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/checkemail.dart';
import 'package:medifind/presentation/pages/signin.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/presentation/widgets/textfieldapp.dart';
import 'package:medifind/static/color.dart';

class Forgotpassword extends StatelessWidget {
  const Forgotpassword({super.key});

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
                hint: "Enter your email adress...",
                label: "Email Adress",
                prefix: Icon(null),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 20),
                height: 40,
                width: double.infinity,
                child: Ebotton(
                  text: "Reset Password",
                  navigation: Checkemail(),
                ),
              ),
            ],
          ),
        ));
  }
}
