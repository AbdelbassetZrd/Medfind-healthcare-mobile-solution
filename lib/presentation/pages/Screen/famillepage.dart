import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/meddetailles.dart';
import 'package:medifind/static/color.dart';
class Famillepage extends StatefulWidget {
  const Famillepage({super.key});

  @override
  State<Famillepage> createState() => _FamillepageState();
}

class _FamillepageState extends State<Famillepage> {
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
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: Icon(Icons.arrow_back),
                                      iconSize: 24, // or adjust as needed
                                    ),
                                    SizedBox(width: 1,),
                                    Material(
                                      elevation: 10,
                                      borderRadius: BorderRadius.circular(30),
                                      child: Container(
                                        height: 40,
                                        width: 300,
                                        child: TextField(
                                          decoration: InputDecoration(
                                            hintText: '  Search for medicaments',
                                            prefixIcon: Icon(Icons.search),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ])),
                    Positioned(
                      top: screenWidth * 0.20,
                      left: screenWidth * 0.04,
                      right: screenWidth * 0.03,
                      child: ClipRRect(
                        child: Container(
                          height: screenHeight*0.84,
                          color: Colors.transparent,
                          child: ListView.builder(
                            itemCount: 30,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: (){Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => Meddetailles()
                                        ));},
                                    child: Text("Doliprane", style: TextStyle(color: AppColor.color1,fontSize: 20)),
                                    style: ElevatedButton.styleFrom(
                                      fixedSize: Size(175, 30), // width: 140, height: 40
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  ElevatedButton(
                                    onPressed: (){Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => Meddetailles()
                                        ));},
                                    child: Text("Doliprane", style: TextStyle(color: AppColor.color1,fontSize: 20)),
                                    style: ElevatedButton.styleFrom(
                                      fixedSize: Size(175, 30), // width: 140, height: 40
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                        ),
                      ),
                    ),
                  ]
              ),
            ))
    );
  }
}
