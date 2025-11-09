import 'dart:async';
import 'package:flutter/material.dart';
import 'package:project01/screens/homeScren.dart';
import 'package:project01/screens/home.dart';
class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  void LoadNextScreen() {
    Timer(Duration(seconds: 5), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return MyHomePage1('');
      }));
    });
  }

  @override
  void initState() {
    super.initState();
    LoadNextScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Image(
                    image: AssetImage('images/screen.png'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
