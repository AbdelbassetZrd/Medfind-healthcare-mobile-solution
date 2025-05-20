import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';

class Textfieldapp extends StatefulWidget {
  final String hint;
  final String label;
  final Widget prefix;
  final double width;
  final TextEditingController controller;
  final bool isPassword;
  final String? errorText; 

  Textfieldapp({
    super.key,
    required this.width,
    required this.controller,
    required this.hint,
    required this.label,
    required this.prefix,
    this.isPassword = false,
    this.errorText, 
  });

  @override
  State<Textfieldapp> createState() => _TextfieldappState();
}

class _TextfieldappState extends State<Textfieldapp> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: AppColor.color6,
            ),
          ),
          SizedBox(height: 3),
          Container(
            margin: EdgeInsets.all(5),
            width: widget.width,
            child: TextField(
              style: TextStyle(color: Colors.white),
              controller: widget.controller,
              obscureText: widget.isPassword ? _obscureText : false,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                    vertical: 16, horizontal: 12), // 👈 Add good padding
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color6, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColor.color6.withOpacity(0.5), width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.redAccent, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.redAccent, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                filled: false,
                fillColor: AppColor.color5.withOpacity(0.2),
                hintText: widget.hint,
                prefixIcon: widget.prefix,
                suffixIcon: widget.isPassword
                    ? IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: AppColor.color6.withOpacity(0.6),
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      )
                    : null,
                prefixIconColor: AppColor.color5.withOpacity(0.4),
                hintStyle: TextStyle(
                  color: AppColor.color6.withOpacity(0.4),
                  fontSize: 15,
                ),
                errorText: widget.errorText,
                errorStyle: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
