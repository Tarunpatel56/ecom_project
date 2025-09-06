import 'dart:async';

import 'package:ecom/swaping/swaping_page.dart';
import 'package:flutter/material.dart';

// import 'first/first_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3), () {
      _navigateTOFirst();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Image.asset('assets/logo.png')],
        ),
      ),
    );
  }

  _navigateTOFirst() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => SwapingPage()),
    );
  }
}
