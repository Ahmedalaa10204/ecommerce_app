import 'package:flutter/material.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> products = [
      'assets/images/hp_black.jpeg',
      'assets/images/hp_sliver.jpeg',
      'assets/images/iphone_15_pro.jpeg',
      'assets/images/surface_gold.jpeg',
      'assets/images/hp_black.jpeg',
      'assets/images/surface_gold.jpeg',
      'assets/images/hp_sliver.jpeg',
      'assets/images/iphone_15_pro.jpeg',
      'assets/images/iphone13.jpeg',
      'assets/images/hp_black.jpeg',
      'assets/images/hp_sliver.jpeg',
      'assets/images/iphone_15_pro.jpeg',
      'assets/images/iphone13.jpeg',
      'assets/images/surface_gold.jpeg',
    ];

    List<String> paymentMethods = [
      "assets/images/apple_pay.png",
      "assets/images/google.png",
      "assets/images/mastercard.jpg",
      "assets/images/paypal.png",
      "assets/images/apple_pay.png",
      "assets/images/google.png",
      "assets/images/mastercard.jpg",
      "assets/images/paypal.png",
      "assets/images/apple_pay.png",
      "assets/images/google.png",
      "assets/images/mastercard.jpg",
      "assets/images/paypal.png",
      "assets/images/apple_pay.png",
      "assets/images/google.png",
      "assets/images/mastercard.jpg",
      "assets/images/paypal.png",
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        centerTitle: true,
        title: Text(
          'Checkout',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Your Address',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Spacer(),
                Text(
                  'Change Address',
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                ),
              ],
            ),
            SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 5),
                    Text(
                      "John Doe, +961-12345678, Schools Street Behind the Official School, Maghdouche Saida, Lebanon, 1600",
                      style:
                          TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Text(
                  'Shopping Mode',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Spacer(),
                Text(
                  'Change Mode',
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                ),
                SizedBox(width: 5),
              ],
            ),
            SizedBox(height: 5),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Flat Rate                                                        \$20.0",
                      style:
                          TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Text(
                  'Your Cart',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Spacer(),
                Text(
                  'View All',
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                ),
                SizedBox(width: 5),
              ],
            ),
            SizedBox(height: 5),
            SizedBox(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Image.asset(products[index]),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Payment Method",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: paymentMethods.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Image.asset(paymentMethods[index]),
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                Text(
                  "Order Summary",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Text(
                  "Coupon",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Spacer(),
                Text(
                  "Add Coupon Code ",
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                ),
                IconButton(
                    onPressed: () {}, icon: Icon(Icons.arrow_forward_ios_sharp))
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total",
                      style:
                          TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
                    ),
                    Text(
                      "\$170.0",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ],
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: () {},
                  child: Text("Pay Now"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
