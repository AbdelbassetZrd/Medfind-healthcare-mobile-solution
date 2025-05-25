import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/models/Medicines.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/static/color.dart';
import 'package:provider/provider.dart';
import 'package:medifind/providers/medicines_provider.dart';
import 'package:medifind/presentation/pages/Screen/meddetailles.dart';

class Famillepage extends StatefulWidget {
  final String familyname;

  const Famillepage({Key? key, required this.familyname}) : super(key: key);

  @override
  State<Famillepage> createState() => _FamillepageState();
}

class _FamillepageState extends State<Famillepage> {
  final TextEditingController medController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<familleProvider>().serchbyfamname(sfamilyname: widget.familyname);
      context.read<familleProvider>().getDatafromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<familleProvider>();
    final medicines = provider.familles;
    final isLoading = provider.isLoading;
    final error = provider.error;
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: AppColor.color1,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Search
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColor.color6,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => NavigationBarExample()),
                      );
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Material(
                      elevation: 5,
                      borderRadius: BorderRadius.circular(30),
                      child: TextField(
                        controller: medController,
                        onChanged: (value) {
                          provider.serchbybrandname(sbname: value);
                        },
                        decoration: InputDecoration(
                          hintText: 'Search for medicaments',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Loading or Error
            if (isLoading)
              Expanded(
                child: Center(
                  child: Lottie.asset("assets/handanim.json"),
                ),
              )
            else if (error.isNotEmpty)
              Expanded(
                child: Center(
                  child: Text("Error: $error", style: TextStyle(color: Colors.red)),
                ),
              )
            else
            // Medicine Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: GridView.builder(
                    itemCount: medicines.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isTablet ? 3 : 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.5,
                    ),
                    itemBuilder: (context, index) {
                      final med = medicines[index];
                      return ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Meddetailles(
                                BrandName: med.brandName,
                                FamilyName: med.genericName,
                                Form: med.form,
                                description: med.description,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          med.brandName,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColor.color1, fontSize: 16),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
