import 'package:bubt_clone/screens/profile.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _currentTime = '';
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _updateTime() {
    if (!mounted) return;
    setState(() {
      _currentTime = DateFormat('EEEE, hh:mm:ss a').format(DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double circleSize = screenWidth * 1.5;

    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: true,
        drawerEnableOpenDragGesture: false,
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                color: Colors.blue,
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: const Text(
                  textAlign: TextAlign.left,
                  'BUBT Annex',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              _buildDrawerItem("Personal Data", Icons.person),
              _buildDrawerItem("Routines", Icons.schedule),
              _buildDrawerItem("Attendance", Icons.check),
              _buildDrawerItem("Present Courses", Icons.book),
              _buildDrawerItem("Results", Icons.assessment),
              _buildDrawerItem("Fees & Waivers", Icons.attach_money),
              _buildDrawerItem("All Courses", Icons.school),
              _buildDrawerItem("Notices", Icons.notification_important),
              _buildDrawerItem("Update Data", Icons.update),
              _buildDrawerItem("Logout", Icons.logout),
            ],
          ),
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              automaticallyImplyLeading: false,
              pinned: false,
              floating: true,
              expandedHeight: 140,
              backgroundColor: Colors.transparent,
              flexibleSpace: Stack(
                children: [
                  Positioned(
                    top: -circleSize * 0.82,
                    left: -screenWidth * 0.25,
                    child: Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 0,
                    right: 0,
                    child: AppBar(
                      automaticallyImplyLeading: false,
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.menu, color: Colors.white),
                          onPressed: () {
                            _scaffoldKey.currentState?.openDrawer();
                          },
                        ),
                      ],
                      title: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 2),
                              ),
                              child: const CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.white,
                                backgroundImage:
                                    AssetImage("assets/images/sajid.jpg"),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Md. Sajedur Rahman',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                                Text(
                                  '22231203060\nB.Sc. Engg in CSE',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          body: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 20), // Added padding
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildInfoCard("Today: $_currentTime", Colors.purple),
                  _buildInfoCard("You have 3 classes today", Colors.red),
                  GestureDetector(
                      onTap: () {
                        Get.to(() => ProfilePage());
                      },
                      child: _buildInfoCard(
                          "Running 1 calendar event on today", Colors.orange)),
                  const SizedBox(height: 10),
                  _buildGridMenu(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String text, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  Widget _buildGridMenu() {
    List<Map<String, dynamic>> menuItems = [
      {"title": "Personal Data", "icon": Icons.person},
      {"title": "Attendance", "icon": Icons.check},
      {"title": "Results", "icon": Icons.assessment},
      {"title": "Routines", "icon": Icons.schedule},
      {"title": "Fees & Waivers", "icon": Icons.attach_money},
      {"title": "Notices", "icon": Icons.notification_important},
      {"title": "Pending Courses", "icon": Icons.pending},
      {"title": "Present Courses", "icon": Icons.co_present},
      {"title": "All Courses", "icon": Icons.cable_outlined},
      {"title": "Calendar", "icon": Icons.calendar_month},
      {"title": "Downloads", "icon": Icons.download_rounded},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.1,
      ),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return _buildGridItem(
          menuItems[index]["title"],
          menuItems[index]["icon"],
        );
      },
    );
  }

  Widget _buildGridItem(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: Colors.blue),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(String title, IconData icon) {
    return Column(
      children: [
        ListTile(
          dense: true,
          leading: Icon(icon, color: Colors.blue),
          title: Text(title, style: const TextStyle(fontSize: 16)),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        const Divider(height: 1, indent: 16, endIndent: 10),
      ],
    );
  }
}
