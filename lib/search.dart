import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20)),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search Here...",
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.mic_sharp),
                  color: Colors.deepPurpleAccent,
                  focusColor: Colors.white,
                  hoverColor: Colors.white,
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              children: [
                Card(
                  child: ListTile(
                    leading: SizedBox(
                      height: 100, // Adjust the height as needed
                      child: Image.asset("assets/images/hp_black.jpeg"),
                    ),
                    title: Text(
                      "hp Laptop",
                      style: TextStyle(fontWeight: FontWeight.w300),
                    ),
                    subtitle: Text("\$200.75",
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                        )),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.trolley, color: Colors.deepPurpleAccent),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: SizedBox(
                      child: Image.asset("assets/images/iphone13.jpeg"),
                    ),
                    title: Text(
                      "iphone 13",
                      style: TextStyle(fontWeight: FontWeight.w300),
                    ),
                    subtitle: Text("\$1000",
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                        )),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.trolley, color: Colors.deepPurpleAccent),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: SizedBox(
                      child: Image.asset("assets/images/surface_gold.jpeg"),
                    ),
                    title: Text(
                      "Surface Gold",
                      style: TextStyle(fontWeight: FontWeight.w300),
                    ),
                    subtitle: Text("\$1459.75",
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                        )),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.trolley, color: Colors.deepPurpleAccent),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
