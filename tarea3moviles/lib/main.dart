import 'package:flutter/material.dart';
import 'widgets/custom_header.dart';
import 'widgets/profile_card.dart';
import 'widgets/category_item.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      //APPBAR
      appBar: AppBar(
        title: const Text("Explore Categories"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.store),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),

      //BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            //Widget buscador
            CustomHeader(),

            SizedBox(height: 20),

            //Widget Tarjeta
            ProfileCard(),

            SizedBox(height: 30),

            Text(
              "Categories",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Expanded(
              child: Column(
                children: [
                  CategoryItem(title: "Skirts"),
                  SizedBox(height: 12),
                  CategoryItem(title: "Hats"),
                  SizedBox(height: 12),
                  CategoryItem(title: "Shoes"),
                  SizedBox(height: 12),
                  CategoryItem(title: "Shirts"),
                  SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),

      //bottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}