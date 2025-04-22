import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/Medicinespage.dart';
import 'package:medifind/presentation/pages/Screen/homepage.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/presentation/pages/Screen/Ordonancespage.dart';
class NavigationBarExample extends StatefulWidget {
  @override
  _NavigationBarExampleState createState() => _NavigationBarExampleState();
}

class _NavigationBarExampleState extends State<NavigationBarExample> {
  int _currentIndex = 2;


  final List<Widget> _pages = [
    Ordonancespage(),
    Center(
        child: Text("map Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
    Homepage(),
    Medicinespage(),
    Center(
        child: Text("Menu Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Colors.white,
        height: 51,
        animationDuration: Duration(milliseconds: 300),
        index: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          Icon(Icons.local_pharmacy, size: 30),
          Icon(Icons.local_hospital, size: 30),
          Icon(Icons.home, size: 30),
          Icon(Icons.ballot_outlined, size: 30),
          Icon(Icons.menu, size: 30),
        ],
      ),
    );
  }
}
