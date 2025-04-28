import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/presentation/pages/Screen/famillepage.dart';
import 'package:medifind/static/color.dart';
class Meddetailles extends StatefulWidget {
  final String BrandName ;
  final String FamilyName ;
  final String Form ;
  final String description ;
  const Meddetailles({Key ? key, required this.BrandName,required this.FamilyName,required this.Form,required this.description}): super(key: key);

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
                              ])),//stack of the cyan blue
                      Positioned(
                        top: screenWidth * 0.20,
                        left: screenWidth * 0.04,
                        right: screenWidth * 0.03,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(17),
                          child: Container(
                            height: screenHeight*0.85,
                            color: Colors.white,
                            width: screenWidth,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Back arrow button
                                Padding(
                                  padding: const EdgeInsets.only(top: 16, left: 8),
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: Icon(Icons.arrow_back, color: Colors.black),
                                    iconSize: 28,
                                  ),
                                ),

                                // Image
                                Align(
                                  alignment: Alignment.topCenter,
                                  child: Container(
                                    height: screenWidth * 0.3,
                                    width: screenWidth,
                                    child: Image.asset("assets/Doliprane.png"),
                                  ),
                                ),
                                Center(
                                  child: Container(
                                    height: screenHeight*0.6,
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
                                                Text(widget.BrandName, style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Regular",)),
                                              ],
                                            ),
                                            SizedBox(height: 10,),
                                            Row(
                                              children: [
                                                Center(child: Text("FamilyName : ", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Bold",))),
                                                Container(
                                                  color: Colors.transparent,
                                                  height: screenWidth*0.1,
                                                  width: screenWidth*0.4,
                                                  child: ElevatedButton(
                                                      onPressed: (){ Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) => Famillepage(familyname: widget.FamilyName,)
                                                          ));},
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: AppColor.color6,
                                                        foregroundColor: AppColor.color1,
                                                        shadowColor: Colors.transparent,
                                                      ),
                                                      child: Center(child: Text(widget.FamilyName, style: TextStyle(fontSize: 16,fontFamily: "Gilroy-Regular")))),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 10,),
                                            Row(
                                              children: [
                                                Text("Form : ", style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Bold",)),
                                                Text(widget.Form, style: TextStyle(fontSize: 20,fontFamily: "Gilroy-Regular",)),
                                              ],
                                            ),
                                            SizedBox(height: 10,),
                                            Column(
                                              children: [
                                                Align(alignment: Alignment.topLeft,child: Text("description : ", style: TextStyle(fontSize: 20, fontFamily: "Gilroy-Bold",))),
                                                Text(widget.description, style: TextStyle(fontSize: 17, fontFamily: "Gilroy-Regular",)),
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

