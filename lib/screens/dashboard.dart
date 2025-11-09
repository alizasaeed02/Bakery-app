import 'package:flutter/material.dart';
class Dashboard extends StatefulWidget {
  String? name;
  Dashboard(this.name);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  void _signout(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Welcome'),
        leading: IconButton(
          onPressed: () {},
          icon: CircleAvatar(
            radius: 17.0,
            backgroundImage: AssetImage('resources/images/r.png'),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _signout(context),
            icon: Icon(Icons.logout),
            tooltip: 'Logout', // Add a tooltip for the icon
          )
        ],
        backgroundColor: Colors.blue,
        toolbarHeight: 80.0,
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: Dashboard('John'),
    debugShowCheckedModeBanner: false,
  ));
}
