import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Categories",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 15,
          ),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(25.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(25.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.deepPurpleAccent),
                borderRadius: BorderRadius.circular(25.0),
              ),
              labelText: "Search Category",
            prefixIcon: Icon(
                Icons.search,
                color: Colors.deepPurpleAccent,
              ),
            ),
          ),
          SizedBox(
            height: 25,
          ),
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adding curves
                      image: DecorationImage(
                        image: AssetImage("assets/images/macbook_black.jpeg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    height: 100,
                    width: 180,
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Text(
                      "Computers",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 20,
              ),
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adding curves
                      image: DecorationImage(
                        image: AssetImage("assets/images/iphone13.jpeg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    height: 100,
                    width: 150,
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Phones &",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "Accessories",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 25,
          ),
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adding curves
                      image: DecorationImage(
                        image: AssetImage("assets/images/macbook_black.jpeg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    height: 100,
                    width: 180,
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Text(
                      "Lights & Lighting",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 20,
              ),
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), // Adding curves
                      image: DecorationImage(
                        image: AssetImage("assets/images/hp_black.jpeg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    height: 100,
                    width: 150,
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Text(
                      "Office Equipments",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
        );
  }
}
