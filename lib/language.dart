import 'package:flutter/material.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  Color _borderColor1 = Colors.grey;
  Color _borderColor2 = Colors.grey;
  Color _borderColor3 = Colors.grey;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Language"),
        centerTitle: true,
      ),
      body: Column(children: [
        Container(
          alignment: Alignment.topCenter,
          child: Text(
            "Select a language",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 50, child: Image.asset("assets/images/english.png")),
            title: Text("English"),
          ),
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 30, child: Image.asset("assets/images/france.png")),
            title: Text("french"),
          ),
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 40,
                child: Image.asset("assets/images/germanjpeg.jpeg")),
            title: Text("german"),
          ),
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 30, child: Image.asset("assets/images/China.png")),
            title: Text("chinese"),
          ),
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 40, child: Image.asset("assets/images/japan.png")),
            title: Text("japanese"),
          ),
        ),
        Card(
          elevation: 5,
          child: ListTile(
            onTap: () {
              setState(() {
                _borderColor1 = Colors.deepPurpleAccent;
              });
            },
            leading: SizedBox(
                height: 30, child: Image.asset("assets/images/trukey.png")),
            title: Text("turkish"),
          ),
        ),
      ]),
    );
  }
}
