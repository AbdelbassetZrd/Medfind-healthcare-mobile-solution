import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/presentation/pages/AuthPages/signup.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/presentation/pages/AuthPages/signin.dart';
import '../../../static/onboarding_data.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  int currentIndex = 0;
  PageController? _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF19214E),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Column(
            children: [
              // Logo and Animation Section
              SizedBox(height: screenHeight * 0.02),
              Text(
                "MediFind",
                style: TextStyle(
                  fontFamily: "Gilroy-Bold",
                  fontSize: screenWidth * 0.08,
                  color: const Color(0xFFE2CADB),
                ),
              ),
              SizedBox(
                height: screenHeight * 0.25,
                width: screenWidth,
                child: Lottie.asset("assets/logo.json"),
              ),

              // Content Section
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: screenHeight * 0.02),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2CADB),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: screenHeight * 0.02),
                      Expanded(
                        child: PageView.builder(
                          itemCount: contents.length,
                          controller: _controller,
                          onPageChanged: (value) {
                            setState(() {
                              currentIndex = value;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.05,
                                vertical: screenHeight * 0.01,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    "Easily access pharmaceutical care with our range of convenient services designed to help you stay healthy.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: "Gilroy-Bold",
                                      fontSize: screenWidth * 0.045,
                                      color: const Color(0xFF282B57),
                                      height: screenWidth*0.003,
                                    ),
                                  ),
                                  CircleAvatar(
                                    backgroundColor: Colors.white,
                                    child: Image.asset(contents[index].image),
                                    radius: screenWidth * 0.18,
                                  ),
                                  Text(
                                    contents[index].title,
                                    style: TextStyle(
                                      fontFamily: 'Gilroy-Bold',
                                      fontSize: screenWidth * 0.05,
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    contents[index].description,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Gilroy-Regular',
                                      fontSize: screenWidth * 0.035,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Button Section
              SizedBox(
                width: double.infinity,
                height: screenHeight * 0.07,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentIndex == contents.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Signup(),
                        ),
                      );
                    }
                    _controller!.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffE2CADB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    currentIndex == contents.length - 1 ? "Get Started" : "Next",
                    style: TextStyle(
                      color: const Color(0xff19214E),
                      fontFamily: "Gilroy-Bold",
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                ),
              ),

              // Login Option (only shows on last page)
              if (currentIndex == contents.length - 1)
                Padding(
                  padding: EdgeInsets.only(top: screenHeight * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Signin(),
                            ),
                          );
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Page Indicator
              SizedBox(height: screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  contents.length,
                      (index) => buildDot(index, context),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  AnimatedContainer buildDot(int index, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      height: screenWidth * 0.015,
      width: currentIndex == index ? screenWidth * 0.06 : screenWidth * 0.015,
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index ? const Color(0xFFE2CADB) : const Color(0xffD9D9D9),
      ),
    );
  }
}