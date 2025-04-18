import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/homepage.dart';
import 'package:medifind/static/color.dart';

class NavigationBarExample extends StatefulWidget {
  @override
  _NavigationBarExampleState createState() => _NavigationBarExampleState();
}

class _NavigationBarExampleState extends State<NavigationBarExample> {
  int _currentIndex = 2;

  final List<Widget> _pages = [
    Center(
        child: Text("doctors Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
    Center(
        child: Text("pharmacy Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
    Homepage(),
    Center(
        child: Text("Search Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
    Center(
        child: Text("Menu Page",
            style: TextStyle(fontSize: 24, color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: AppColor.color1,
        color: Colors.white,
        height: 57,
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
          Icon(Icons.search, size: 30),
          Icon(Icons.menu, size: 30),
        ],
      ),
    );
  }
}
