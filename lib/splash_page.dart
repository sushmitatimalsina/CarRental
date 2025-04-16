
import 'package:carrentalsystem/Core/util/route_const.dart';
import 'package:carrentalsystem/Core/util/route_generator.dart';
import 'package:carrentalsystem/Core/util/string_const.dart';
import 'package:carrentalsystem/Core/util/string_utils.dart';
import 'package:flutter/cupertino.dart';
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
    // Navigate to next screen after 3 seconds
    Future.delayed(const Duration(seconds: 5), () {
      RouteGenerator.navigateToPage(context, Routes.getStartedRoute);
    });
  }
  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(splashLogoPath, 
            width: MediaQuery.of(context).size.width*0.75,)
          ],
        ),
      ),
    );
  }
}