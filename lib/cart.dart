import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<Map<String, dynamic>> cartItems = [
    {
      'name': "Bluetooth Printer",
      'price': 200.75,
      'image': "assets/images/hp_black.jpeg",
      'quantity': 1,
    },
    {
      'name': "Macbook '22 Air",
      'price': 2800.0,
      'image': "assets/images/hp_sliver.jpeg",
      'quantity': 1,
    },
    {
      'name': "Iphone 14 ProMax",
      'price': 1459.0,
      'image': "assets/images/macbook_black.jpeg",
      'quantity': 1,
    },
    {
      'name': "Anti-Blue Light Glasses",
      'price': 70.0,
      'image': "assets/images/hp_sliver.jpeg",
      'quantity': 1,
    },
    {
      'name': "WaterProof Smart Watch",
      'price': 245.75,
      'image': "assets/images/hp_black.jpeg",
      'quantity': 1,
    },
  ];

  void incrementQuantity(int index) {
    setState(() {
      cartItems[index]['quantity']++;
    });
  }

  void decrementQuantity(int index) {
    setState(() {
      if (cartItems[index]['quantity'] > 1) {
        cartItems[index]['quantity']--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double subtotal = cartItems.fold(
        0, (sum, item) => sum + (item['price'] * item['quantity']));
    double total =
        subtotal; // You can add additional charges to total if needed

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Your Cart"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("${cartItems.length} Products"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.asset(
                        item['image'],
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['name'],
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "\$${item['price']}",
                              style:
                                  TextStyle(color: Colors.purple, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.add),
                            onPressed: () => incrementQuantity(index),
                          ),
                          Text(
                            item['quantity'].toString(),
                            style: TextStyle(fontSize: 18),
                          ),
                          IconButton(
                            icon: Icon(Icons.remove),
                            onPressed: () => decrementQuantity(index),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Subtotal: \$${subtotal.toStringAsFixed(2)}"),
                    Container(
                      height: 5,
                      color: Colors.blueGrey.shade100,
                      width: MediaQuery.of(context).size.width * 0.5,
                    ),
                    Text("Total: \$${total.toStringAsFixed(2)}"),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "Checkout",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                    backgroundColor: Colors.deepPurpleAccent,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
