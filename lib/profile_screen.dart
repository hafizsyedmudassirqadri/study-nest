import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF41358C),
                      Color(0xFF6250C7),
                      Color(0xFF9480E9),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.08),

                    // Profile Avatar
                    CircleAvatar(
                      radius: width * 0.105,
                      backgroundColor: const Color(0xFFF4AC3D),
                      child: Text(
                        'TS',
                        style: TextStyle(
                          fontSize: width * 0.07,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.012),

                    // User Name
                    Text(
                      'Taba Sualeh',
                      style: TextStyle(
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: height * 0.006),

                    // Email
                    Text(
                      'taba@studynest.app',
                      style: TextStyle(
                        fontSize: width * 0.035,
                        color: Colors.white70,
                      ),
                    ),

                    SizedBox(height: height * 0.015),

                    // Statistics
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.045),
                      child: Row(
                        children: [
                          Expanded(child: summaryCard('4', 'Total', width)),

                          SizedBox(width: width * 0.025),

                          Expanded(child: summaryCard('3', 'Pending', width)),

                          SizedBox(width: width * 0.025),

                          Expanded(child: summaryCard('1', 'Done', width)),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.015),
                  ],
                ),
              ),

              SizedBox(height: height * 0.025),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    // Next Session
                    profileCard(
                      'Next session',
                      'Data Structures revision',
                      width,
                    ),

                    SizedBox(height: height * 0.015),

                    // Completion Rate
                    profileCard('Completion rate', '75%', width),

                    SizedBox(height: height * 0.015),

                    // Member Since
                    profileCard('Member since', 'Sep 2026', width),

                    SizedBox(height: height * 0.035),

                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      height: height * 0.065,
                      child: OutlinedButton(
                        onPressed: () {
                          // Logout functionality
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF41358C),
                          side: const BorderSide(color: Color(0xFF41358C)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, size: width * 0.045),

                            SizedBox(width: width * 0.025),

                            Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: width * 0.04,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.025),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Statistics Card
  Widget summaryCard(String number, String title, double width) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: width * 0.035),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: width * 0.065,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF41358C),
            ),
          ),

          Text(
            title,
            style: TextStyle(
              fontSize: width * 0.032,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // Reusable Profile Information Card
  Widget profileCard(String title, String value, double width) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: width * 0.033,
              color: Colors.grey.shade600,
            ),
          ),

          SizedBox(width: width * 0.025),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: width * 0.033,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
