import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/models/prescriptions.dart';
import 'package:provider/provider.dart';
import '../../../providers/prescription_provider.dart';
class Ordonancespage extends StatefulWidget {
  const Ordonancespage({super.key});

  @override
  State<Ordonancespage> createState() => _OrdonancespageState();
}

class _OrdonancespageState extends State<Ordonancespage> {
  List<bool> _expanded = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PrescriptionProvider>(context, listen: false).getDatafromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrescriptionProvider>(context);
    provider.getDatafromAPI();
    List<Prescription> prescriptions = provider.prescriptions;
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;
    final padding = screenWidth * 0.04;
    if (_expanded.length != prescriptions.length) {
      _expanded = List.filled(prescriptions.length, false);
    }
    return Container(
      height: screenHeight,
      decoration: BoxDecoration(
        color: AppColor.color1,
      ),
      child: Stack(
        children: [
          Container(
            height: screenHeight * 0.3,
            decoration: BoxDecoration(
              color: AppColor.color6,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Center(
                  child: Positioned(
                      top: 65,
                      child: provider.isLoading?Lottie.asset("assets/handanim.json"):Text("")),
                )
              ],
            ),
          ), // stack of the cyan blue with search bar
          Positioned(
            top: screenWidth * 0.125,
            left: screenWidth * 0.04,
            right: screenWidth * 0.03,
            child: provider.isLoading?Center(child: Text("",style: TextStyle(color: Colors.pink),)):provider.error.isNotEmpty?Text(provider.error):ClipRRect(
              child: Positioned(
                height: screenHeight * 0.765,
                child: Column(
                      children: [
                        Center(
                          child: Text(
                            "My Prescriptions",
                            style: TextStyle(
                              fontFamily: "Gilroy-Bold",
                              fontSize: 30,
                              color: Color(0xFFE2CADB),
                            ),
                          ),
                        ),
                        Container(
                          height: screenHeight * 0.838,
                          child: ListView.builder(
                              itemCount: prescriptions.length,
                              itemBuilder: (context, index) {
                                final p = prescriptions[index];
                                return Card(
                                  color: Colors.blue[100],
                                  margin: EdgeInsets.all(padding * 0.5),
                                  child: Column(
                                    children: [
                                      ListTile(
                                        contentPadding: EdgeInsets.symmetric(horizontal: padding),
                                        title: Text(
                                          p.createdAt,
                                          style: TextStyle(fontSize: screenWidth * 0.045),
                                        ),
                                        subtitle: Text(
                                          p.doctor.firstName,
                                          style: TextStyle(fontSize: screenWidth * 0.04),
                                        ),
                                        trailing: Icon(
                                          _expanded[index] ? Icons.expand_less : Icons.expand_more,
                                          size: screenWidth * 0.06,
                                        ),
                                        onTap: () {
                                          setState(() {
                                            _expanded[index] = !_expanded[index];
                                          });
                                        },
                                      ),
                                      if (_expanded[index])
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: padding,
                                            vertical: padding * 0.5,
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Email: ${p.doctor.email}',
                                                style: TextStyle(fontSize: screenWidth * 0.035),
                                              ),
                                              Text(
                                                'Phone: ${p.doctor.id}',
                                                style: TextStyle(fontSize: screenWidth * 0.035),
                                              ),
                                              SizedBox(height: screenHeight * 0.01),
                                              Text(
                                                'Medications:',
                                                style: TextStyle(fontWeight: FontWeight.bold),
                                              ),
                                              Container(
                                                width: screenWidth,
                                                padding: EdgeInsets.all(padding * 0.5),
                                                margin: EdgeInsets.only(top: padding * 0.5),
                                                decoration: BoxDecoration(
                                                  color: Colors.pink[100],
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: p.medicines.map((med) => Text(
                                                    med.brandName,
                                                    style: TextStyle(fontSize: screenWidth * 0.05),
                                                  ))
                                                      .toList(),
                                                ),
                                              ),
                                              SizedBox(height: screenHeight * 0.01),
                                              Text(
                                                'We appreciate your confidence.',
                                                style: TextStyle(fontSize: screenWidth * 0.035),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            )
                          ),
                      ],
                    )
              ),
            ),
          ),
        ],
      ),
    );
  }
}
