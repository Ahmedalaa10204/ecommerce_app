import 'package:flutter/material.dart';

class ShippingAddress extends StatefulWidget {
  ShippingAddress({super.key});

  @override
  _ShippingAddressState createState() => _ShippingAddressState();
}

class _ShippingAddressState extends State<ShippingAddress> {
  Color _borderColor1 = Colors.grey;
  Color _borderColor2 = Colors.grey;
  Color _borderColor3 = Colors.grey;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Your Shipping Address",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: InkWell(
              onTap: () {
                setState(() {
                  if (_borderColor1 == Colors.grey) {
                    _borderColor1 = Colors.deepPurpleAccent;
                  } else {
                    _borderColor1 = Colors.grey;
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: _borderColor1, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Text(
                    "John Doe +961-12345678",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "School Street Behind the Official School, Maghdouche, Saida, Lebanon, 1600",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                  leading:
                      Icon(Icons.location_on, color: Colors.deepPurpleAccent),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: InkWell(
              onTap: () {
                setState(() {
                  if (_borderColor1 == Colors.grey) {
                    _borderColor1 = Colors.deepPurpleAccent;
                  } else {
                    _borderColor1 = Colors.grey;
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: _borderColor2, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Text("John Doe +961-12345678",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    "School Street Behind the Official School, Maghdouche, Saida, Lebanon, 1600",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                  leading: Icon(
                    Icons.location_on,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: InkWell(
              onTap: () {
                setState(() {
                  if (_borderColor1 == Colors.grey) {
                    _borderColor1 = Colors.deepPurpleAccent;
                  } else {
                    _borderColor1 = Colors.grey;
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: _borderColor3, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Text("John Doe +961-12345678",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    "School Street Behind the Official School, Maghdouche, Saida, Lebanon, 1600",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                  ),
                  leading: Icon(
                    Icons.location_on,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
