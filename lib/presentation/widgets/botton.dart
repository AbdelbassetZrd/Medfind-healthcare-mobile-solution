// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/signin.dart';

import 'package:medifind/static/color.dart';

class Ebotton extends StatelessWidget {
  String text;
  Widget navigation;
  Ebotton({
    super.key,
    required this.text,
    required this.navigation,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => navigation));
      },
      child: Text(
        text,
        style: TextStyle(
            color: AppColor.color1, fontWeight: FontWeight.bold, fontSize: 17),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.color5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}

class Obotton extends StatefulWidget {
  String text;
  Widget navigation;
  Obotton({super.key, required this.text, required this.navigation});

  @override
  State<Obotton> createState() => _ObottonState();
}

class _ObottonState extends State<Obotton> {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => widget.navigation,
            ));
      },
      child: Text(
        widget.text,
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
  Widget navigation;
  Tbotton({super.key, required this.text, required this.navigation});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => navigation));
      },
      child: Text(
        text,
        style: TextStyle(
          color: AppColor.color5,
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
  Orbotton({
    Key? key,
    required this.iconimage,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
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
