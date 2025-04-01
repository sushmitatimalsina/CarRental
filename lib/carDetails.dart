import 'package:flutter/material.dart';

class Cardetails extends StatefulWidget {
  const Cardetails({super.key});

  @override
  State<Cardetails> createState() => _CardetailsState();
}

class _CardetailsState extends State<Cardetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("details"),
      ),
    );
  }
}