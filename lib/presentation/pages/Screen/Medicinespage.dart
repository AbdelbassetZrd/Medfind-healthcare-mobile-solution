import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/models/Medicines.dart';
import 'package:medifind/presentation/pages/Screen/meddetailles.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/presentation/pages/Screen/famillepage.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:provider/provider.dart';


class Medicinespage extends StatefulWidget {
  const Medicinespage({super.key});

  @override
  State<Medicinespage> createState() => _MedicinespageState();
}

class _MedicinespageState extends State<Medicinespage> {
  late TextEditingController Medcontroller;

  @override
  void initState() {
    super.initState();
    Medcontroller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final provider = Provider.of<MedicinesProvider>(context);
    provider.getDatafromAPI();
    List<Medicines> medicines = provider.medicines;
    String eror = provider.error;
    (context).read<MedicinesProvider>().serchbybrandname(sbname: Medcontroller.text);
    return Scaffold(
        backgroundColor: AppColor.color1,
        body:
        SafeArea(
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
                               child: TextField(
                                 controller:Medcontroller ,
                                 decoration: InputDecoration(
                                   hintText: '  Search for medicaments',
                                   prefixIcon: Icon(Icons.search),
                                   border: InputBorder.none,
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Center(
                           child: Positioned(
                               top: 65,
                               child: provider.isLoading?Lottie.asset("assets/handanim.json"):Text("")),
                         )

                       ])),//stack of the cyan blue with search bar
               Positioned(
                 top: screenWidth * 0.20,
                 left: screenWidth * 0.04,
                 right: screenWidth * 0.03,
                 child: provider.isLoading?Center(child: Text("",style: TextStyle(color: Colors.pink),)):provider.error.isNotEmpty?Text(""):ClipRRect(
                   child: Container(
                     height: screenHeight*0.785,
                     color: Colors.transparent,
                     child: ListView.builder(
                       itemCount: medicines.length ~/ 2,
                       itemBuilder: (context, index) {
                         return Row(
                           children: [
                             ElevatedButton(
                                 onPressed: (){ Navigator.push(
                                     context,
                                     MaterialPageRoute(
                                     builder: (context) => Meddetailles(
                                       BrandName: provider.medicines[index * 2 ].brandName,
                                       FamilyName: provider.medicines[index * 2 ].genericName,
                                       Form: provider.medicines[index * 2 ].form,
                                       description: provider.medicines[index * 2 ].description,
                                     )
                                     ));},
                                 child: Text(provider.medicines[index * 2].brandName, style: TextStyle(color: AppColor.color1,fontSize: 17)),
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
                                         BrandName: provider.medicines[index * 2 +1].brandName,
                                         FamilyName: provider.medicines[index * 2 +1].genericName,
                                         Form: provider.medicines[index * 2 +1].form,
                                         description: provider.medicines[index * 2 +1].description,
                                       )
                                   ));},
                                 child: Text(provider.medicines[index * 2 +1].brandName, style: TextStyle(color: AppColor.color1,fontSize: 17)),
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
               ),//liste of medicines
              ]
           ),
         ))
    );
  }
}
