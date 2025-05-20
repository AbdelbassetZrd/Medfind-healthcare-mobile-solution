import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medifind/presentation/pages/AuthPages/forgotpassword.dart';
import 'package:medifind/presentation/widgets/botton.dart';
import 'package:medifind/static/color.dart';

class Checkemail extends StatefulWidget {
  @override
  State<Checkemail> createState() => _CheckemailState();
}

class _CheckemailState extends State<Checkemail> {
  final List<TextEditingController> _controllers =
      List.generate(5, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(5, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _focusNodes[0].requestFocus();
  }

  void _onChanged(String value, int index) {
    if (value.length > 1) {
      _controllers[index].text = value[value.length - 1];
    }

    if (value.isNotEmpty && index < 4) {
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
                      Container(
                        child: Text(
                          "Check your email ",
                          style: TextStyle(
                              color: AppColor.color6,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.symmetric(vertical: 10),
                        child: Text(
                          "we sent a reset link to aym.....@gmail.com enter 5 digit code that mentiond in the email",
                          style: TextStyle(
                            color: AppColor.color6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(5, (index) {
                    return SizedBox(
                      width: 56,
                      height: 56,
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
                  child: Ebotton(
                      text: Text(
                        "Verfify code",
                        style: TextStyle(
                            color: AppColor.color1,
                            fontWeight: FontWeight.bold,
                            fontSize: 17),
                      ),
                      navigation: () {}),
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
                        text: "Resend email",
                        navigation: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Forgotpassword(),
                              ));
                        })
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
