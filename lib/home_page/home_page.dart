import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ecom/checkout/Check_out.dart';
import 'package:ecom/home_page/cart_screen.dart';
import 'package:ecom/home_page/home_screen1.dart';
import 'package:ecom/profile/profile.dart';
import 'package:ecom/search/search_page.dart';
import 'package:flutter/material.dart';


import 'home_screen.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
   HomeScreen1(), CheckOut(), SearchPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
  

      body: screens[selectedIndex],

      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        items: <Widget>[
          Icon(Icons.home, size: 30),
          Icon(Icons.favorite, size: 30),
          Icon(Icons.shopping_cart, size: 30),
          Icon(Icons.search, size: 30),
        ],
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });

          //Handle button tap
        },
      ),
    
     );
  }
}
