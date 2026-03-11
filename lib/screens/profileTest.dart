import 'package:flutter/material.dart';

class ProfileTest extends StatelessWidget {
  const ProfileTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.elliptical(250, 180),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 40,
                      ),
                      Text(
                        'Md. Sajedur Rahman',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                            color: Colors.deepOrangeAccent,
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          'Regular',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Positioned(
                        top: 40,
                        left: 16,
                        child: IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      Positioned(
                        bottom: -50, // Positioned below the blue container
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.deepPurpleAccent
                                    .withOpacity(0.5), // Shadow color
                                spreadRadius: 2, // Adjust spread
                                blurRadius: 8, // Adjust blur
                                offset: Offset(0,
                                    4), // Offset for shadow (bottom direction)
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 47,
                              backgroundImage: AssetImage(
                                  'assets/images/sajid.jpg'), // Replace with your image
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: 90,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(.2),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    )
                  ]),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.deepPurpleAccent,
                    ),
                    child: Text(
                      'Personal Information',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  buildInfoRow("Name", "Md. Sajedur Rahman"),
                  buildDivider(),
                  buildInfoRow("ID", "22231203060"),
                  buildDivider(),
                  buildInfoRow("Department", "B.Sc. Engg in CSE"),
                  buildDivider(),
                  buildInfoRow("Intake", "43 Section: 2"),
                  buildDivider(),
                  buildInfoRow("Email", "developersajid.net@gmail.com"),
                  buildDivider(),
                  buildInfoRow("Mobile", "01318956323"),
                  buildDivider(),
                  buildInfoRow("Gender", "Male"),
                  buildDivider(),
                  buildInfoRow("Blood Group", "A+"),
                  buildDivider(),
                  buildInfoRow(
                      "Admission Semester", "Fall, 2022-23 (Trimester)"),
                  buildDivider(),
                  buildInfoRow("End Semester", "-"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildInfoRow(String title, String value) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
          ),
        )
      ],
    ),
  );
}

Widget buildDivider() {
  return Divider(
    thickness: 0.5,
    height: 1,
    color: Colors.grey,
  );
}
