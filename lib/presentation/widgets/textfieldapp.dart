import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';

class Textfieldapp extends StatelessWidget {
  String hint;
  String label;
  Widget prefix;
  TextEditingController controller = TextEditingController();
  Textfieldapp({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
    required this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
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
            height: 40,
            width: double.infinity,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColor.color5.withOpacity(0.3),
                hintText: hint,
                prefixIcon: prefix,
                prefixIconColor: Colors.white.withOpacity(0.4),
                hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.4), fontSize: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
