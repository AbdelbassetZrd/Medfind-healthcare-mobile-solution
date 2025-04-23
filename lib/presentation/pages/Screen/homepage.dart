import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import 'package:medifind/static/color.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late PageController _pageController;
  int _currentPage = 0;

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirm Logout"),
          content: Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              child: Text("Cancel",
                  style: TextStyle(
                    color: AppColor.color1,
                  )),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.color6,
              ),
              child: Text(
                "Logout",
                style: TextStyle(
                  color: AppColor.color1,
                ),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Signin(),
                    )); // Just close for now
                // Add your logout logic here later
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.color1,
      body: SafeArea(
        child: Column(
          children: [
            // Top Section
            Container(
              height: screenHeight * 0.3,
              decoration: BoxDecoration(
                color: AppColor.color6,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Icons
                  Positioned(
                    left: screenWidth * 0.04,
                    top: screenWidth * 0.04,
                    child: IconButton(
                      onPressed: () {
                        showLogoutDialog(context);
                      },
                      icon: Icon(Icons.logout, color: Colors.white, size: 30),
                    ),
                  ),
                  Positioned(
                    right: screenWidth * 0.14,
                    top: screenWidth * 0.05,
                    child: Icon(Icons.person, color: Colors.white, size: 28),
                  ),
                  Positioned(
                    right: screenWidth * 0.05,
                    top: screenWidth * 0.05,
                    child: Icon(Icons.notifications_none,
                        color: Colors.white, size: 28),
                  ),

                  // Search Bar
                  Positioned(
                    top: screenWidth * 0.2,
                    left: screenWidth * 0.05,
                    right: screenWidth * 0.05,
                    child: Material(
                      elevation: 10,
                      borderRadius: BorderRadius.circular(30),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for medicaments',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ),
                  // Doctor Card (with overflow)
                  Positioned(
                    top: screenWidth * 0.45,
                    left: screenWidth * 0.08,
                    right: screenWidth * 0.08,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        color: Colors.white,
                        height: screenHeight * 0.16,
                      ),
                    ),
                  ),
                  Positioned(
                    top: screenHeight * 0.38,
                    right: screenWidth * 0.2,
                    left: screenWidth * 0.2,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return AnimatedContainer(
                            duration: Duration(milliseconds: 400),
                            margin: EdgeInsets.symmetric(
                              horizontal: 3,
                            ),
                            width: _currentPage == index ? 13 : 13,
                            height: 13,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? Colors.white
                                  : AppColor.color6.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
