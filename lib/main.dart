import 'package:flutter/material.dart';
import 'package:flutter_navigation/screens/home_screen.dart';
import 'package:flutter_navigation/screens/car_screen.dart';
import 'package:flutter_navigation/screens/profiledetail_screen.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final RxInt screenIndex = 0.obs;

  final List<Widget> screens = [
    const HomeScreen(),
    const SettingScreen(),
     ProfiledetailScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SHOWROOM DITS KICAU",

      home: Obx(
        () => Scaffold(
          body: IndexedStack(
            index: screenIndex.value,
            children: screens,
          ),

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: screenIndex.value,

            onTap: (value) {
              screenIndex.value = value;
            },

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.directions_car),
                label: "Car",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.description),
                label: "Form",
              ),
            ],
          ),
        ),
      ),
    );
  }
}