// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medifind/presentation/pages/AuthPages/resetpassword.dart';

import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/services/Authservice.dart';
import 'package:medifind/static/color.dart';

class Checkemail extends StatefulWidget {
  final String email;
  final bool isForPasswordReset;

  const Checkemail({
    Key? key,
    required this.email,
    required this.isForPasswordReset,
  }) : super(key: key);
  @override
  State<Checkemail> createState() => _CheckemailState();
}

class _CheckemailState extends State<Checkemail> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool isVerifying = false;

  @override
  void initState() {
    super.initState();
    _focusNodes[0].requestFocus();
  }

  void _onChanged(String value, int index) {
    if (value.length > 1) {
      _controllers[index].text = value[value.length - 1];
    }

    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    }
  }

  void _onKey(RawKeyEvent event, int index) {
    if (event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
      _controllers[index - 1].clear();
    }
  }

  Future<void> _verifyOtp() async {
    final otp = _controllers.map((c) => c.text).join();

    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a 6-digit OTP")),
      );
      return;
    }

    setState(() {
      isVerifying = true;
    });

    final authService = AuthService();
    final success = await authService.verifyOtp(widget.email, otp);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Verified!")),
      );

      if (widget.isForPasswordReset) {
        // Navigate to reset password page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Resetpassword(),
          ),
        );
      } else {
        // Navigate to signin page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Signin(),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid or expired OTP")),
      );
    }

    setState(() {
      isVerifying = false;
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.color1,
          leading: null,
        ),
        backgroundColor: AppColor.color1,
        body: SingleChildScrollView(
          child: Container(
            height: double.maxFinite,
            width: double.maxFinite,
            margin: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Check your email ",
                        style: TextStyle(
                            color: AppColor.color6,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.symmetric(vertical: 10),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "We sent a reset link to ",
                                style: TextStyle(
                                  color: AppColor.color6,
                                ),
                              ),
                              TextSpan(
                                text: widget.email,
                                style: TextStyle(
                                  color: AppColor.color4,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const TextSpan(
                                text:
                                    ". Enter the 6 digit code mentioned in the email.",
                                style: TextStyle(
                                  color: AppColor.color6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: screenwidth * 0.12,
                      height: screenwidth * 0.12,
                      child: RawKeyboardListener(
                        focusNode: FocusNode(),
                        onKey: (event) => _onKey(event, index),
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (value) => _onChanged(value, index),
                          decoration: InputDecoration(
                            counterText: '',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: AppColor.color6),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: AppColor.color6),
                            ),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }),
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  height: 40,
                  width: double.infinity,
                  child: isVerifying
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColor.color4,
                          ),
                        )
                      : Ebotton(
                          text: Text(
                            "Verify code",
                            style: TextStyle(
                                color: AppColor.color1,
                                fontWeight: FontWeight.bold,
                                fontSize: 17),
                          ),
                          navigation: _verifyOtp,
                        ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Haven’t got the email yet ?",
                      style: TextStyle(color: AppColor.color6),
                    ),
                    Tbotton(
                        color: AppColor.color4,
                        text: "Resend OTP",
                        navigation: () async {
                          if (widget.isForPasswordReset) {
                            final authService =
                                AuthService3(); // the forgotPassword class
                            final message =
                                await authService.forgotPassword(widget.email);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message == null
                                    ? 'OTP resent to your email'
                                    : message),
                              ),
                            );
                          } else {
                            final authService = AuthService();
                            final success =
                                await authService.resendOtp(widget.email);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(success
                                    ? 'OTP resent to your email'
                                    : 'Failed to resend OTP. Try again later.'),
                              ),
                            );
                          }
                        }),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
