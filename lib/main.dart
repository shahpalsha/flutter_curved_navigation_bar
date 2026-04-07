import 'package:flutter/material.dart';
import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final pages = const [
    Center(child: Text('Home Page',style: TextStyle(fontSize: 30,color: Colors.pink),)),
    Center(child: Text('Search Page',style: TextStyle(fontSize: 30,color: Colors.deepPurple),)),
    Center(child: Text('Favorite Page',style: TextStyle(fontSize: 30,color: Colors.purple),)),
    Center(child: Text('Profile Page',style: TextStyle(fontSize: 30,color: Colors.teal),)),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Curved Navigation Bar',style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.indigo,
        ),
        backgroundColor: Colors.grey.shade100,
        body: pages[currentIndex],
        bottomNavigationBar: FlutterCurvedNavigationBar(
          height: 85,
          initialIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          barColor: Colors.indigoAccent,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          items: const [
            CurvedNavigationItem(
              icon: Icon(Icons.home,size: 30),
              label: 'Home',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.search,size: 30),
              label: 'Search',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.favorite,size: 30),
              label: 'Favorite',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.person,size: 30),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}