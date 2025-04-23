import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';

class Textfieldapp extends StatelessWidget {
  String hint;
  String label;
  Widget prefix;
  double width;
  final TextEditingController controller;
  Textfieldapp({
    super.key,
    required this.width,
    required this.controller,
    required this.hint,
    required this.label,
    required this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.only(
        bottom: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColor.color6),
          ),
          SizedBox(
            height: 3,
          ),
          Container(
            margin: EdgeInsets.all(5),
            height: screenHeight * 0.06,
            width: width,
            child: TextField(
              style: TextStyle(color: Colors.white),
              controller: controller,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color6, width: 0),
                  borderRadius: BorderRadius.circular(0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color6, width: 0),
                  borderRadius: BorderRadius.circular(4),
                ),
                filled: false,
                fillColor: AppColor.color5.withOpacity(0.2),
                hintText: hint,
                prefixIcon: prefix,
                prefixIconColor: AppColor.color5.withOpacity(0.4),
                hintStyle: TextStyle(
                    color: AppColor.color6.withOpacity(0.4), fontSize: 15),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.color6, width: 1),
                  borderRadius: BorderRadius.circular(0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
