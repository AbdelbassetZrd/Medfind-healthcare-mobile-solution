import 'package:flutter/material.dart';
import 'package:medifind/presentation/pages/Screen/servicespages.dart/Tudolist.dart';
import 'package:medifind/presentation/pages/Screen/servicespages.dart/remiderpage.dart';
import 'package:medifind/static/color.dart';
import 'package:provider/provider.dart';

import '../../../models/prescriptions.dart';
import '../../../providers/prescription_provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<Map<String, dynamic>> _announcements = [
    {
      'title': 'Medication Reminder',
      'description': 'Don\'t forget to take your daily prescriptions',
      'icon': Icons.medication_outlined,
    },
    {
      'title': 'New Features Available',
      'description': 'Check out our latest updates in the app',
      'icon': Icons.new_releases_outlined,
    },
    {
      'title': 'Health Tips',
      'description': 'Stay hydrated and get enough sleep',
      'icon': Icons.health_and_safety_outlined,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) {
        setState(() {
          _currentPage = next;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrescriptionProvider>(context);
    provider.getDatafromAPI();
    List<Prescription> prescriptions = provider.prescriptions;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = screenWidth * 0.04;

    return Scaffold(
      backgroundColor: AppColor.color1,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // First Widget: Announcement Section
              AnnouncementSection(
                pageController: _pageController,
                currentPage: _currentPage,
                announcements: _announcements,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
              ),
              SizedBox(height: screenHeight * 0.06),
              // Second Widget: Services Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: ServicesSection(),
              ),
              SizedBox(height: padding * 2),
              prescriptions.isNotEmpty
                  ? Container(
                margin: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: padding,
                    vertical: padding * 0.5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Latest prescription ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColor.color6,
                        ),
                      ),
                      SizedBox(height: screenWidth * 0.08),
                      Text(
                        "Doctor name : ${prescriptions.last.doctor.firstName} ${prescriptions[0].doctor.lastName}",
                        style: TextStyle(fontSize: screenWidth * 0.035),
                      ),
                      Text(
                        "Date : ${prescriptions.last.createdAt}",
                        style: TextStyle(fontSize: screenWidth * 0.035),
                      ),
                      Text(
                        'Email: ${prescriptions.last.doctor.email}',
                        style: TextStyle(fontSize: screenWidth * 0.035),
                      ),
                      Text(
                        'Phone: ${prescriptions.last.doctor.id}',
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
                          color: Colors.blueGrey[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: prescriptions.last.medicines
                              .map((med) => Text(
                            med.brandName,
                            style: TextStyle(
                              fontSize: screenWidth * 0.05,
                              color: AppColor.color6,
                            ),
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
              )
                  : SizedBox.shrink(),


            ],
          ),
        ),
      ),
    );
  }
}

// Widget 1: Announcement Section
class AnnouncementSection extends StatelessWidget {
  final PageController pageController;
  final int currentPage;
  final List<Map<String, dynamic>> announcements;
  final Function(int) onPageChanged;

  const AnnouncementSection({
    Key? key,
    required this.pageController,
    required this.currentPage,
    required this.announcements,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight * 0.25,
      decoration: BoxDecoration(
        color: AppColor.color6,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // App logo icon
          Positioned(
            left: screenWidth * 0.04,
            top: screenWidth * 0.07,
            child: ShaderMask(
              shaderCallback: (Rect bounds) {
                return LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.purple
                  ], // Choose your gradient colors
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds);
              },
              child: Text(
                "medifind",
                style: TextStyle(
                  color: Colors
                      .white, // This color will be replaced by the gradient
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Gilroy-Bold",
                ),
              ),
            ),
          ),

          // Notification icon
          Positioned(
            right: screenWidth * 0.05,
            top: screenWidth * 0.05,
            child: IconButton(
              onPressed: () {},
              icon:
                  Icon(Icons.notifications_none, color: Colors.white, size: 35),
            ),
          ),

          // Announcement Carousel
          Positioned(
            top: screenWidth * 0.2,
            left: 0,
            right: 0,
            child: SizedBox(
              height: screenHeight * 0.18,
              child: PageView.builder(
                controller: pageController,
                itemCount: announcements.length,
                onPageChanged: onPageChanged,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Container(
                            height: screenWidth * 0.15,
                            width: screenWidth * 0.15,
                            decoration: BoxDecoration(
                              color: AppColor.color6.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              announcements[index]['icon'],
                              color: AppColor.color6,
                              size: 30,
                            ),
                          ),
                          SizedBox(
                            width: screenWidth * 0.05,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  announcements[index]['title'],
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.color6,
                                  ),
                                ),
                                SizedBox(height: screenWidth * 0.02),
                                Text(
                                  announcements[index]['description'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Indicator dots
          Positioned(
            top: screenWidth * 0.6,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(announcements.length, (index) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 3),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? AppColor.color6
                        : Colors.white.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget 2: Services Section
class ServicesSection extends StatelessWidget {
  const ServicesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = screenWidth * 0.04;

    // Services data
    final List<Map<String, dynamic>> services = [
      {
        'icon': Icons.document_scanner_outlined,
        'navigate': () => TodoListPage(),
      },
      {
        'icon': Icons.medication_rounded,
        'navigate': () => DoctorCalendarPage(),
      },
      {
        'icon': Icons.list_alt,
        'navigate': () => TodoListPage(),
      },
    ];

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Services",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColor.color6,
            ),
          ),
          SizedBox(height: padding),

          // Grid of service items
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: screenWidth * 0.07,
            ),
            itemCount: services.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  final destination = services[index]['navigate'];
                  if (destination != null && destination != '') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => destination()),
                    );
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.color6.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        services[index]['icon'],
                        size: screenWidth * 0.1,
                        color: AppColor.color6,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
