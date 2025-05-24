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
        body: SingleChildScrollView(
          child: Container(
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
                  width: double.infinity,
                  controller: forgotcontroller,
                  hint: "Enter your email adress...",
                  label: "Email Adress",
                  prefix: Icon(Icons.email),
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  height: 40,
                  width: double.infinity,
                  child: Ebotton(
                      text: Text(
                        "reset password",
                        style: TextStyle(
                            color: AppColor.color1,
                            fontWeight: FontWeight.bold,
                            fontSize: 17),
                      ),
                      navigation: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Checkemail(

                            ),
                          ),
                        );
                      }),
                ),
              ],
            ),
          ),
        ));
  }
}
