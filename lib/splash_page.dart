import 'package:carrentalsystem/letStart.dart';
import 'package:flutter/material.dart';
 

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Letstart()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(""),
          Center(
            child: SizedBox(
                height: 300,
                width: 300,
                child: Image.asset("assets/images/rental.png")),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 30),
            child: Text(
              "version 1.0.0",
              style: TextStyle(fontSize: 13),
            ),
          )
        ],
      ),
    );
  }
}
