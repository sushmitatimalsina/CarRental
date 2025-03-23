import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.orange),
              Text("New York ,USA", style: TextStyle(color: Colors.black)),
            ],
          ),
          Icon(Icons.notifications,color: Colors.black,)
        ]),
      ),
    );
  }
}
