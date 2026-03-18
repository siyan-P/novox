import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:novox/features/home/ui/home_screen.dart';

import '../../../Configurations/AppConfig.dart';
import '../../Student/ui/studentsList.dart';
import '../../Settings/ui/Settings.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int currentIndex = 0;

  final List<Widget> _childrens = [
    const HomeScreen(),
    StudentList(),
    const SettingPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: AppConfig.primaryAppClr,
        selectedIndex: currentIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            label: 'Student List',
          ),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      body: _childrens[currentIndex],
    );
  }
}
