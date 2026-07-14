import 'package:flutter/material.dart';
import 'package:flutter_navigation/screens/home_screen.dart';
import 'package:flutter_navigation/screens/car_screen.dart';
import 'package:flutter_navigation/screens/profiledetail_screen.dart';
import 'package:flutter_navigation/screens/location_screen.dart';
import 'package:flutter_navigation/theme.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final RxInt screenIndex = 0.obs;

  final List<Widget> screens = [
    const HomeScreen(),
    const SettingScreen(),
    const ProfiledetailScreen(),
    const LocationScreen(),
  ];

  final List<BottomNavigationBarItem> navItems = [
    const BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "Home"),
    const BottomNavigationBarItem(icon: Icon(Icons.directions_car_rounded), label: "Car"),
    const BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: "Form"),
    const BottomNavigationBarItem(icon: Icon(Icons.location_on_rounded), label: "Lokasi"),
  ];

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SHOWROOM DITS KICAU",
      theme: AppTheme.theme,

      home: Obx(
        () => Scaffold(
          body: IndexedStack(index: screenIndex.value, children: screens),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: screenIndex.value,
            onTap: (value) => screenIndex.value = value,
            items: navItems,
          ),
        ),
      ),
    );
  }
}
