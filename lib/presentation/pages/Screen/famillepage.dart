import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/models/Medicines.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/static/color.dart';
import 'package:provider/provider.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:medifind/presentation/pages/Screen/meddetailles.dart';
class Famillepage extends StatefulWidget {
  final String familyname ;
  const Famillepage({Key ? key, required this.familyname}): super(key: key);
  @override
  State<Famillepage> createState() => _FamillepageState();
}

class _FamillepageState extends State<Famillepage> {
  late TextEditingController Medcontroller;

  @override
  void initState() {
    super.initState();
    Medcontroller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    (context).read<familleProvider>().serchbyfamname(sfamilyname: widget.familyname);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final provider = Provider.of<familleProvider>(context);
    (context).read<familleProvider>().serchbybrandname(sbname: Medcontroller.text);
    provider.getDatafromAPI();
    List<Medicines> onefamillemed = provider.familles;
    String eror = provider.error;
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
                                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> NavigationBarExample(
                                        )));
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
                                          controller: Medcontroller,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Center(
                                child: Positioned(
                                    top: 65,
                                    child: provider.isLoading?Lottie.asset("assets/handanim.json"):Text("")),
                              )


                            ])),
                    Positioned(
                      top: screenWidth * 0.20,
                      left: screenWidth * 0.04,
                      right: screenWidth * 0.03,
                      child: provider.isLoading?Center(child: Text("",style: TextStyle(color: Colors.pink),)):provider.error.isNotEmpty?Text(""):ClipRRect(
                        child: Container(
                          height: screenHeight*0.84,
                          color: Colors.transparent,
                          child: ListView.builder(
                            itemCount: onefamillemed.length ~/2,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: (){ Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => Meddetailles(
                                              BrandName: onefamillemed[index * 2 ].brandName,
                                              FamilyName: onefamillemed[index * 2 ].genericName,
                                              Form: onefamillemed[index * 2 ].form,
                                              description: onefamillemed[index * 2 ].description,
                                            )
                                        ));},
                                    child: Text(onefamillemed[index * 2].brandName, style: TextStyle(color: AppColor.color1,fontSize: 17)),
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
                                    onPressed: (){ Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => Meddetailles(
                                              BrandName: onefamillemed[index * 2 +1].brandName,
                                              FamilyName: onefamillemed[index * 2 +1].genericName,
                                              Form: onefamillemed[index * 2 +1].form,
                                              description: onefamillemed[index * 2 +1].description,
                                            )
                                        ));},
                                    child: Text(onefamillemed[index * 2 +1].brandName, style: TextStyle(color: AppColor.color1,fontSize: 17)),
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
