import 'package:flutter/material.dart';

class signUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SafeArea(
          child: Row(
            children: [
              SizedBox(
                width: 20,
              ),
              Text(
                "sign up !",
                style: TextStyle(fontSize: 30),
              ),
            ],
          ),
        ),
        Row(
          children: [
            SizedBox(
              width: 20,
            ),
            Text(
              "please eneter your information below to sign in",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(
          height: 50,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/market_logo.png",
              height: 100,
              width: 100,
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'name',
              hintText: 'please enter your name',
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email',
              hintText: 'please enter your email',
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: EdgeInsets.all(8.0),
          child: TextField(
            obscureText: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
              hintText: 'please enter your password',
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "mainlayout");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF9578F0),
              padding: EdgeInsets.symmetric(horizontal: 150, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
            ),
            child: Text(
              "Login",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Already have an account ?"),
            TextButton(
              onPressed: () {},
              child: Text("Sign in"),
            ),
          ],
        ),
      ],
    ));
  }
}
