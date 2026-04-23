import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text("Layout Demo"),
        centerTitle: true,
        leading: Icon(Icons.menu),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [

            
            Row(
  children: [
    Expanded(child: buildBoxImage()),
    SizedBox(width: 10),
    Expanded(child: buildBoxImage()),
  ],
),

            SizedBox(height: 20),

            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildMenuItem(),
                buildMenuItem(),
                buildMenuItem(),
              ],
            ),

            SizedBox(height: 20),

            
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Judul Konten",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit."),
                SizedBox(height: 5),
                Text("Sed do eiusmod tempor incididunt ut labore et dolore."),
              ],
            )
          ],
        ),
      ),
    );
  }

  
  Widget buildBoxImage() {
  return Container(
    height: 150, // tinggi boleh tetap
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
    ),
    child: Icon(Icons.image, size: 50, color: Colors.grey),
  );
}

  
  Widget buildMenuItem() {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(height: 8),
        Text("Icon"),
        SizedBox(height: 5),
        Text(
          "Deskripsi",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}
