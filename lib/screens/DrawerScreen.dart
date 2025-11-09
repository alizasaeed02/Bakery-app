import 'package:flutter/material.dart';
import 'package:project01/Screens/FeedbackScreen.dart';
import 'package:project01/Screens/homeScren.dart';
import 'package:project01/Screens/textfields.dart';
import 'package:project01/screens/signup.dart';
import 'About.dart';

Widget buildDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        DrawerHeader(
          decoration: BoxDecoration(

            color: Colors.teal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(
                  image:AssetImage("logo.jpg"),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Fresh Bakers',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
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
