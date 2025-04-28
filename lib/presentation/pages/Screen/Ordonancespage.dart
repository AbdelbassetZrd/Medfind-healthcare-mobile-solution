import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';
import 'package:medifind/models/prescriptions.dart';

class Ordonancespage extends StatefulWidget {
  const Ordonancespage({super.key});

  @override
  State<Ordonancespage> createState() => _OrdonancespageState();
}

class _OrdonancespageState extends State<Ordonancespage> {
  List<Prescription> prescriptions = [
    Prescription(
      date: '30/10/2005',
      doctorName: 'Bill Arthur',
      email: 'a.bill@gmail.com',
      phone: '+33 123 456 789',
      medications: ['Paracetamol 500mg', 'Ibuprofen 200mg', 'Amoxicillin 250mg', 'alkohol dozéé 2000Litres'],
    ),
  ];

  List<bool> _expanded = [];

  @override
  void initState() {
    super.initState();
    _expanded = List.filled(prescriptions.length, false);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;
    final padding = screenWidth * 0.04;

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
              children: [],
            ),
          ), // stack of the cyan blue with search bar
          Positioned(
            top: screenWidth * 0.125,
            left: screenWidth * 0.04,
            right: screenWidth * 0.03,
            child: ClipRRect(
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
                                        p.date,
                                        style: TextStyle(fontSize: screenWidth * 0.045),
                                      ),
                                      subtitle: Text(
                                        p.doctorName,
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
                                              'Email: ${p.email}',
                                              style: TextStyle(fontSize: screenWidth * 0.035),
                                            ),
                                            Text(
                                              'Phone: ${p.phone}',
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
                                                children: p.medications.map((med) => Text(
                                                  med,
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
                          ),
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
