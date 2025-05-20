// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:medifind/static/color.dart';

class Ebotton extends StatelessWidget {
  Widget text;
  final Function() navigation;
  Ebotton({
    super.key,
    required this.text,
    required this.navigation,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: navigation,
      child: text,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.color5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}

class Obotton extends StatelessWidget {
  String text;
  final Function() navigation;
  Obotton({super.key, required this.text, required this.navigation});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: navigation,
      child: Text(
        text,
        style: TextStyle(
            color: AppColor.color5, fontWeight: FontWeight.bold, fontSize: 17),
      ),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}

class Tbotton extends StatelessWidget {
  String text;
  Color color;
  final Function() navigation;
  Tbotton(
      {super.key,
      required this.text,
      required this.navigation,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: navigation,
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.normal,
          fontSize: 15,
        ),
      ),
    );
  }
}

class Orbotton extends StatelessWidget {
  String iconimage;
  String text;
  final Function() navigation;
  Orbotton({
    Key? key,
    required this.iconimage,
    required this.text,
    required this.navigation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: navigation,
      child: Row(
        children: [
          Image(
            image: AssetImage(iconimage),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 10, color: AppColor.color1),
            ),
          ),
        ],
      ),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}
