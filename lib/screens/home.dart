import 'package:flutter/material.dart';
import 'package:project01/screens/signup.dart';
import 'package:project01/screens/textfields.dart';
import 'package:project01/screens/FeedbackScreen.dart';
import 'package:project01/screens/About.dart';
import 'package:project01/screens/homeScren.dart';
import 'package:project01/screens/table.dart'; // Import the TablePage
import 'package:project01/screens/dbmanager.dart'; // Import the DBManager

class MyHomePage1 extends StatefulWidget {
  final String title;

  MyHomePage1(this.title);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage1> {
  String? _selectedMenuItem; // Track the selected menu item
  String? _selectedSetting; // Track the selected setting
  List<String> _settingsItems = ['Database Manager', 'Erase Cookies']; // List of settings items

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasty Food :)'),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image(
            image: NetworkImage(
                "https://th.bing.com/th/id/R.41fbe318477fdfbae1df825f4aa1ac59?rik=K9k23zCKincN7g&pid=ImgRaw&r=0"),
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 20.0,
            right: 20.0,
            child: ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
              ),
              child: Text(
                'welcome ...',
                style: TextStyle(fontSize: 30.0),
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Image.asset('images/logo.jpg'),
            ),
            Divider(height: 10.0, color: Colors.grey),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('SignIn'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => SigninPage()));
              },
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('SignUp'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpPage()));
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('About'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => BakeryInfoPage()));
              },
            ),
            ListTile(
              leading: Icon(Icons.feedback),
              title: Text('Feedback'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => FeedbackPage()));
              },
            ),
            Divider(height: 10.0, color: Colors.grey),
            ListTile(
              title: Text('Settings'),
              onTap: () {
                // Toggle the settings menu visibility
                setState(() {
                  _selectedMenuItem = 'Settings';
                });
              },
            ),
            // Conditional rendering of the settings dropdown menu
            if (_selectedMenuItem == 'Settings')
              ListTile(
                title: DropdownButton<String>(
                  value: _selectedSetting,
                  items: _settingsItems.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedSetting = newValue;
                      // Perform actions based on the selected setting
                      if (newValue == 'Database Manager') {
                        Navigator.pop(context);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => TablePage()));
                      } else if (newValue == 'Erase Cookies') {
                        // Erase database data
                        _eraseCookies(context);
                      }
                    });
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Function to erase database data
  void _eraseCookies(BuildContext context) async {
    await DBManager.instance.deleteAllUsers();
    // Show an alert message
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Cookies Deleted'),
          content: Text('All cookies have been deleted.'),
          actions: <Widget>[
            ElevatedButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
