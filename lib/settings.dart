import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Settings"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Card(
              child: ListTile(
                title: Text("Push Notifications"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("On / Off",
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 15,
                        )),
                    SizedBox(width: 10),
                    Switch(
                      value: true,
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Theme"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Light / Dark",
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 15,
                        )),
                    SizedBox(width: 10),
                    Switch(
                      value: false,
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Language"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("English",
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 15,
                        )),
                    SizedBox(width: 10),
                    Icon(
                      Icons.arrow_right,
                      size: 30,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
