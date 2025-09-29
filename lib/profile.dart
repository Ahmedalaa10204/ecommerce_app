import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int _selectedIndex = 4;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  height: 40,
                ),
                Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage:
                          AssetImage("assets/images/iphone13.jpeg"),
                    ),
                    Column(
                      children: [
                        Text(
                          "John Doe",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("My Account"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(context, 'myAccount');
                  },
                )),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.shopping_bag),
                  title: Text("My Orders"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(context, 'myorders');
                  },
                )),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.language),
                  title: Text("Language Settings"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(context, 'language');
                  },
                )),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text("Shipping Address"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(context, "shipping_address");
                  },
                )),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.credit_card),
                  title: Text("My Cards"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(context, "myCards");
                  },
                )),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.settings),
                    title: Text("Settings"),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.pushNamed(context, "settings");
                    },
                  ),
                ),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.privacy_tip),
                  title: Text("Privacy Policy"),
                  trailing: Icon(Icons.arrow_forward_ios),
                )),
                Card(
                    child: ListTile(
                  leading: Icon(Icons.question_answer),
                  title: Text("FAQ"),
                  trailing: Icon(Icons.arrow_forward_ios),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
