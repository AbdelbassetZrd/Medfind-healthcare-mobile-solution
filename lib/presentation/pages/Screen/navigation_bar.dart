import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/Edirprofile.dart';
import 'package:medifind/presentation/pages/Screen/Medicinespage.dart';
import 'package:medifind/presentation/pages/Screen/homepage.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/presentation/pages/Screen/Ordonancespage.dart';
import 'package:medifind/presentation/pages/Screen/map.dart';

class NavigationBarExample extends StatefulWidget {
  @override
  _NavigationBarExampleState createState() => _NavigationBarExampleState();
}

class _NavigationBarExampleState extends State<NavigationBarExample> {
  int _currentIndex = 2;
    TextEditingController myMedController = TextEditingController(text: "");
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      Ordonancespage(),
      map(Medcontroller: myMedController), // fixed class name + param
      Homepage(),
      Medicinespage(),
      EditProfilePage(),
    ];
  }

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
          Icon(Icons.map, size: 30),
          Icon(Icons.home, size: 30),
          Icon(Icons.ballot_outlined, size: 30),
          Icon(Icons.person, size: 30),
        ],
      ),
    );
  }
}
