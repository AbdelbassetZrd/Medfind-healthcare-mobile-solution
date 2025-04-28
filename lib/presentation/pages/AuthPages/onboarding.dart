import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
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
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Color(0xFF19214E),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            Column(
              children: [
                SizedBox(
                  height: screenWidth*0.1,
                ),
                Container(
                  height: screenWidth*0.1,
                  child: Text("MediFind",
                      style: TextStyle(
                          fontFamily: "Gilroy-Bold",
                          fontSize: 30,
                          color: Color(0xFFE2CADB))),
                ),
                Container(
                    height: screenHeight*0.28,
                    width: screenWidth,
                    child: Lottie.asset("assets/logo.json")),
              ],
            ),
            Expanded(
                flex: 3,
                child: Stack(
                  children: [
                    Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: screenHeight*0.51, // Adjust height as needed
                          width: screenWidth*0.885,
                          decoration: BoxDecoration(
                            color: Color(0xFFE2CADB),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(children: [
                            SizedBox(
                              height: 30,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      flex: 3,
                                      child: PageView.builder(
                                          itemCount: contents.length,
                                          controller: _controller,
                                          onPageChanged: (value) {
                                            setState(() {
                                              currentIndex = value;
                                            });
                                          },
                                          itemBuilder: (context, index) {
                                            return Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                      child: Text(
                                                    "Easily access pharmaceutical care with \nour range of convenien services designed \nto help you stay healthy.",
                                                    style: TextStyle(
                                                        fontFamily:
                                                            "Gilroy-Bold",
                                                        fontSize: 17,
                                                        color:
                                                            Color(0xFF282B57)),
                                                  )),
                                                  SizedBox(
                                                    height: 25,
                                                  ),
                                                  CircleAvatar(
                                                    child: Image.asset(
                                                        contents[index].image),
                                                    radius: 70,
                                                  ),
                                                  const SizedBox(
                                                    height: 20,
                                                  ),
                                                  Text(
                                                    contents[index].title,
                                                    style: const TextStyle(
                                                      fontFamily: 'Gilroy-Bold',
                                                      fontSize: 28,
                                                      color: Colors.white70,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 20),
                                                  Text(
                                                    textAlign: TextAlign.center,
                                                    contents[index].description,
                                                    style: const TextStyle(
                                                      fontFamily:
                                                          'Gilroy-Regular',
                                                      fontSize: 14,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 25,
                                                  )
                                                ]);
                                          }))
                                ],
                              ),
                            ),
                          ]),
                        ))
                  ],
                )),
            SizedBox(
              height: screenWidth*0.02,
            ),
            Container(
              height: screenWidth*0.14,
              child: ElevatedButton(
                onPressed: () {
                  if (currentIndex == contents.length - 1) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NavigationBarExample(),
                        ));
                  }
                  _controller!.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffE2CADB),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 17),
                  child: Text(
                      currentIndex == contents.length - 1
                          ? "Get Started"
                          : "Next",
                      style: TextStyle(
                          color: Color(0xff19214E),
                          fontFamily: "Gilroy-Bold",
                          fontSize: 16)),
                ),
              ),
            ),//button
            SizedBox(
              height: screenWidth*0.03,
            ),
            Container(
              height: currentIndex== contents.length -1 ? screenWidth*0.09:0,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(
                  currentIndex == contents.length - 1
                      ? "Already have an account ? "
                      : "",
                  style: TextStyle(color: Colors.white),
                ),
                if (currentIndex == contents.length - 1)
                  ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Signin(),
                            ));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff19214E),
                      ),
                      child: Text(
                        currentIndex == contents.length - 1 ? "login" : "",
                        style: TextStyle(color: Colors.blueAccent),
                      ))
              ]),
            ),
            SizedBox(
              height: screenWidth*0.05,
            ),
            Container(
              height: screenWidth*0.03,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    contents.length,
                    (index) => buildDot(index, context),
                  )),
            ),
          ]),
        ));
  }

  AnimatedContainer buildDot(int index, BuildContext context) {
    return AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        height: 5,
        width: currentIndex == index ? 24 : 6,
        margin: const EdgeInsets.only(right: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: currentIndex == index ? Color(0xFFE2CADB) : Color(0xffD9D9D9),
        ));
  }
}
