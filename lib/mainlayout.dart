import 'package:ecommerce_app/cart.dart';
import 'package:ecommerce_app/category.dart';
import 'package:ecommerce_app/home.dart';
import 'package:ecommerce_app/profile.dart';
import 'package:ecommerce_app/search.dart';
import 'package:ecommerce_app/wishlist.dart';
import 'package:flutter/material.dart';

class Mainlayout extends StatefulWidget {
  const Mainlayout({super.key});

  @override
  State<Mainlayout> createState() => _MainlayoutState();
}

class _MainlayoutState extends State<Mainlayout> {
  @override
  int crentindex = 0;
  List<Widget> screens = [
    Home(),
    Category(),
    Search(),
    Cart(),
    Wishlist(),
    Profile(),
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[crentindex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: crentindex,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: false,
          showSelectedLabels: false,
          onTap: (value) {
            setState(() {
              crentindex = value;
            });
          },
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: 'Category',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ]),
    );
  }
}
  //   bottomNavigationBar: BottomNavigationBar(
  //   items: const <BottomNavigationBarItem>[
  //     BottomNavigationBarItem(
  //       icon: Icon(Icons.home),
  //       label: 'Home',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Icon(Icons.shopping_cart),
  //       label: 'Cart',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Icon(Icons.search),
  //       label: 'Search',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Icon(Icons.favorite),
  //       label: 'Favorite',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Icon(Icons.person),
  //       label: 'Profile',
  //     ),
  //   ],
  //   // currentIndex: _selectedIndex,
  //   selectedItemColor: Colors.deepPurpleAccent,
  //   unselectedItemColor: Colors.grey,
  //   // onTap: _onItemTapped,
  // ),
