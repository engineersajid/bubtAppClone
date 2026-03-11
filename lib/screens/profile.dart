import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top Header
            Stack(
              clipBehavior: Clip.none, // Ensure elements can overflow
              alignment: Alignment.center,
              children: [
                // Blue Background
                Container(
                  height: 260, // Height for circular appearance
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.elliptical(500, 200),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center, // Center the content
                    children: [
                      const SizedBox(
                          height: 40), // Added spacing above the text
                      const Text(
                        "Md. Sajedur Rahman",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                          height: 4), // Reduced spacing between texts
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "Regular",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(
                          height: 20), // Spacing for avatar positioning
                    ],
                  ),
                ),
                // Back Icon
                Positioned(
                  top: 40,
                  left: 16,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                // Profile Image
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
                          offset: Offset(
                              0, 4), // Offset for shadow (bottom direction)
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
            const SizedBox(height: 90), // Ensures proper spacing after header
            // Personal Information Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Purple Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.deepPurpleAccent,
                      borderRadius: BorderRadius.vertical(
                          //top: Radius.circular(16),
                          ),
                    ),
                    child: const Text(
                      "Personal Information",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  // Information Rows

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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDivider() {
    return const Divider(
      color: Colors.grey,
      height: 1,
      thickness: 0.5,
    );
  }
}
