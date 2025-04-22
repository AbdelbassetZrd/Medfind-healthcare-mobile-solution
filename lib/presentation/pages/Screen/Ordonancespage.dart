import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';
class Ordonancespage extends StatefulWidget {
  const Ordonancespage({super.key});

  @override
  State<Ordonancespage> createState() => _OrdonancespageState();
}

class _OrdonancespageState extends State<Ordonancespage> {

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: AppColor.color1,
        body: Container(
              height: screenHeight ,
              decoration: BoxDecoration(
                color: AppColor.color1,
              ),
              child: Stack(
                  children:[
                    Container(
                        height: screenHeight * 0.3,
                        decoration: BoxDecoration(
                          color: AppColor.color6,
                          borderRadius:BorderRadius.vertical(bottom: Radius.circular(40)),
                        ),
                        child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                            ])),//stack of the cyan blue with search bar
                    Positioned(
                      top: screenWidth * 0.20,
                      left: screenWidth * 0.04,
                      right: screenWidth * 0.03,
                      child: ClipRRect(
                        child: Container(
                          height: screenHeight*0.785,
                          color: Colors.transparent,
                          child: ListView.builder(
                            itemCount: 10,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  Text("ordonance $index")
                                ],
                              );
                            },
                          ),

                        ),
                      ),
                    ),
                  ]
              ),
            ));
  }
}
