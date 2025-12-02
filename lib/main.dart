import 'package:flutter/material.dart';
import 'pages/legumes_page.dart';
import 'pages/animation_page.dart';
import 'pages/contact_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
 const MyApp({super.key});
  
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    LegumesPage(),
    AnimationPage(),
    ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "Légumes"),
            BottomNavigationBarItem(icon: Icon(Icons.animation), label: "Animations"),
            BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: "Contact"),
          ],
        ),
      ),
    );
  }
}