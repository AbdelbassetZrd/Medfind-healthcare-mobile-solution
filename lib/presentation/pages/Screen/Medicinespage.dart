import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/models/Medicines.dart';
import 'package:medifind/presentation/pages/Screen/meddetailles.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:provider/provider.dart';

class Medicinespage extends StatefulWidget {
  const Medicinespage({super.key});

  @override
  State<Medicinespage> createState() => _MedicinespageState();
}

class _MedicinespageState extends State<Medicinespage> {
  TextEditingController Medcontroller = TextEditingController();
  int _visibleItems = 16; // Initially show 16 medicines

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MedicinesProvider>(context, listen: false).getDatafromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final provider = Provider.of<MedicinesProvider>(context);

    provider.getDatafromAPI();
    provider.serchbybrandname(sbname: Medcontroller.text);
    List<Medicines> medicines = provider.medicines;
    String eror = provider.error;

    return Scaffold(
      backgroundColor: AppColor.color1,
      body: SafeArea(
        child: Container(
          height: screenHeight,
          decoration: BoxDecoration(
            color: AppColor.color1,
          ),
          child: Stack(
            children: [
              // Top search bar container
              Container(
                height: screenHeight * 0.3,
                decoration: BoxDecoration(
                  color: AppColor.color6,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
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
                          height: 50,
                          child: TextField(
                            controller: Medcontroller,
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
                        child: provider.isLoading ? Lottie.asset("assets/handanim.json") : Text(""),
                      ),
                    ),
                  ],
                ),
              ),

              // Medicine buttons list and load more
              Positioned(
                top: screenWidth * 0.20,
                left: screenWidth * 0.04,
                right: screenWidth * 0.03,
                child: provider.isLoading
                    ? Center(child: Text(""))
                    : eror.isNotEmpty
                    ? Text("Error: $eror")
                    : ClipRRect(
                  child: Container(
                    height: screenHeight * 0.785,
                    color: Colors.transparent,
                    child: ListView.builder(
                      itemCount: (_visibleItems / 2).ceil() + 1, // +1 for Load More button
                      itemBuilder: (context, index) {
                        if (index < _visibleItems ~/ 2) {
                          int i = index * 2;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                if (i < medicines.length)
                                  Expanded(
                                    child: _buildMedicineButton(context, medicines[i]),
                                  ),
                                if (i + 1 < medicines.length)
                                  SizedBox(width: 12),
                                if (i + 1 < medicines.length)
                                  Expanded(
                                    child: _buildMedicineButton(context, medicines[i + 1]),
                                  ),
                              ],
                            ),
                          );
                        } else {
                          // "Load More" button
                          return Center(
                            child: TextButton.icon(
                              onPressed: () {
                                setState(() {
                                  _visibleItems = (_visibleItems + 16).clamp(0, medicines.length);
                                });
                              },
                              icon: Icon(Icons.expand_more),
                              label: Text("Load More"),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMedicineButton(BuildContext context, Medicines medicine) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Meddetailles(
              BrandName: medicine.brandName,
              FamilyName: medicine.genericName,
              Form: medicine.form,
              description: medicine.description,
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: screenHeight * 0.025),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Text(
        medicine.brandName,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColor.color1,
          fontSize: screenWidth * 0.045,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
