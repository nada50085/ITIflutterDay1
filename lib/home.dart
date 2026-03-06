import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentIndex = 0;

  final List<Widget> pages = [
    const Center(child: Text("Home Page")),
    const Center(child: Text("Search Page")),
    const Center(child: Text("Profile Page")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 102, 58, 224),
        title: const Text("Trendify"),
        centerTitle: true,
      ),

    
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
  backgroundColor: const Color.fromARGB(255, 115, 75, 228),

  currentIndex: currentIndex,

  selectedItemColor: Colors.white,
  unselectedItemColor: Colors.white70,

  onTap: (index) {
    setState(() {
      currentIndex = index;
    });
  },

  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: "Home",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.search),
      label: "Search",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: "Profile",
    ),
  ],
),);
  }
}