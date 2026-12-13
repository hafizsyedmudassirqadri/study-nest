import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_nest/home_screen.dart';
import 'package:study_nest/profile_screen.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  RxInt myScreenIndex = 0.obs;

  List<Widget> myScreenList = [HomeScreen(), const ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF6F5FA),

        body: myScreenList[myScreenIndex.value],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: myScreenIndex.value,

          backgroundColor: Colors.white,

          selectedItemColor: const Color(0xFF6250C7),

          unselectedItemColor: Colors.black54,

          selectedFontSize: width * 0.035,

          unselectedFontSize: width * 0.030,

          iconSize: width * 0.065,

          type: BottomNavigationBarType.fixed,

          elevation: 8,

          onTap: (index) {
            myScreenIndex.value = index;
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
