import 'package:ecommerce_app/mainlayout.dart';
import 'package:ecommerce_app/my_account.dart';
import 'package:ecommerce_app/my_card.dart';
import 'package:ecommerce_app/my_orders.dart';
import 'package:ecommerce_app/notifications.dart';
import 'package:ecommerce_app/search.dart';
import 'package:ecommerce_app/settings.dart';
import 'package:ecommerce_app/signInScreen.dart';
import 'package:ecommerce_app/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/signUpScreen.dart';
import 'package:ecommerce_app/verification.dart';
import 'package:ecommerce_app/cart.dart';
import 'package:ecommerce_app/category.dart';
import 'package:ecommerce_app/chechout.dart';
import 'package:ecommerce_app/home.dart';
import 'package:ecommerce_app/language.dart';
import 'package:ecommerce_app/paymentScreen.dart';
import 'package:ecommerce_app/product_detail.dart';
import 'package:ecommerce_app/profile.dart';
import 'package:ecommerce_app/shipping_addres.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "cart": (context) => Cart(),
        "category": (context) => Category(),
        "checkout": (context) => Checkout(),
        "home": (context) => Home(),
        "language": (context) => Language(),
        "mainlayout": (context) => Mainlayout(),
        "paymentScreen": (context) => PaymentScreen(),
        "product_detail": (context) => ProductDetail(),
        "profile": (context) => Profile(),
        "shipping_address": (context) => ShippingAddress(),
        "signUpScreen": (context) => signUpScreen(),
        "verification": (context) => Verification(),
        "wishlist": (context) => Wishlist(),
        "search": (context) => Search(),
        "myAccount": (context) => MyAccount(),
        "myorders": (context) => MyOrders(),
        "settings": (context) => Settings(),
        "myCards": (context) => MyCard(),
        "notification": (context) => Notifications(),
        "signInScreen": (context) => signInScreen(),
      },
      initialRoute: "signInScreen",
      debugShowCheckedModeBanner: false,
    );
  }
}
