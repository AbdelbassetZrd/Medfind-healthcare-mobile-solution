import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/static/color.dart';
class Meddetailles extends StatefulWidget {
  const Meddetailles({super.key});

  @override
  State<Meddetailles> createState() => _MeddetaillesState();
}

class _MeddetaillesState extends State<Meddetailles> {
  @override
    Widget build(BuildContext context) {
      final screenHeight = MediaQuery.of(context).size.height;
      final screenWidth = MediaQuery.of(context).size.width;
      return Scaffold(
          backgroundColor: AppColor.color1,
          body: SafeArea(
              child: Container(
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
                                Positioned(
                                  top: 30,
                                  left: screenWidth * 0.05,
                                  right: screenWidth * 0.05,
                                  child: Material(
                                    elevation: 10,
                                    borderRadius: BorderRadius.circular(30),
                                    child: Container(
                                      height: 40,
                                      width: 360,
                                      child: Align(
                                        child: IconButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          icon: Icon(Icons.arrow_back),
                                          iconSize: 24, // or adjust as needed
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ])),//stack of the cyan blue
                      Positioned(
                        top: screenWidth * 0.20,
                        left: screenWidth * 0.04,
                        right: screenWidth * 0.03,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(17),
                          child: Container(
                            height: screenHeight*0.785,
                            color: Colors.white,
                            child: Column(
                              children: [
                                Container(
                                    height: screenHeight*0.3,
                                    width: screenWidth,
                                    child: Image.asset( "assets/Doliprane.png")),
                                //Lottie.asset("assets/Meddetailles.json",),
                                Container(
                                  height: screenHeight*0.46,
                                  width: screenWidth*0.8,
                                  child: Card(
                                    color: AppColor.color6,
                                    margin: EdgeInsets.all(0.8),
                                    elevation: 10,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    child: Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start, // Align text from the start
                                        children: [
                                          Row(
                                            children: [
                                              Text("BrandName : ", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Bold",)),
                                              Text("  Doliprane", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Regular",)),
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text("FamilyName : ", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Bold",)),
                                              Text("  Paracétamol", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Regular",)),
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text("Form : ", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Bold",)),
                                              Text(" Tablet", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Regular",)),
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Column(
                                            children: [
                                              Align(alignment: Alignment.topLeft,child: Text("description : ", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Bold",))),
                                              Text(" Acarbose is an alpha-glucosidase inhibitor used to treat type 2 diabet…", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Regular",)),
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Column(
                                            children: [
                                              Align(alignment: Alignment.topLeft,child: Text("Dosage & Administration :  ", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Bold",))),
                                              Row(
                                                children: [
                                                  Text("Recommended Dosage:", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Bold",)),
                                                  Text("500 MG", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Regular",)),],
                                              ),
                                              Column(
                                                children: [
                                                  Align(alignment: Alignment.topLeft,child: Text("Time to Take:  ", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Bold",))),
                                                  Text(" 2 times in a a day in the morning and at night ", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Regular",)),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )

                              ],
                            )
                          ),
                        ),
                      ),//s
                    ]
                ),
              ))
      );
    }
  }

