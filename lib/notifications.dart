import 'package:flutter/material.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Promotions",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Column(
            children: [
              Card(
                child: ListTile(
                  title: Text(
                      " lorem ipsum dolor sit amet, consectetur adipiscing",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("10:00 AM"),
                  leading: Image.asset("assets/images/macbook_black.jpeg"),
                ),
              ),
              Card(
                child: ListTile(
                  title: Text(
                      " lorem ipsum dolor sit amet, consectetur adipiscing",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("10:00 AM"),
                  leading: Image.asset("assets/images/hp_black.jpeg"),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text("Your Activity",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Column(
            children: [
              Card(
                child: ListTile(
                  title: Text("  Order Arrived",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      " lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt10:00 AM",
                      style: TextStyle(fontWeight: FontWeight.w300)),
                  leading: Icon(Icons.check_circle_outline,
                      color: Colors.deepPurpleAccent, size: 40),
                ),
              ),
              SizedBox(height: 5),
              Card(
                child: ListTile(
                    title: Text("Order Success",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt10:00 AM10:00 AM",
                        style: TextStyle(fontWeight: FontWeight.w300)),
                    leading: Icon(Icons.safety_check_outlined,
                        color: Colors.deepPurpleAccent, size: 40)),
              ),
              SizedBox(height: 5),
              Card(
                child: ListTile(
                  title: Text("payment Confirmed",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      "lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt10:00 AM10:00 AM",
                      style: TextStyle(fontWeight: FontWeight.w300)),
                  leading: Icon(
                    Icons.payment_outlined,
                    color: Colors.deepPurpleAccent,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
