import 'package:flutter/material.dart';
import 'package:project01/screens/signup.dart';
import 'package:project01/screens/dbmanager.dart';
import 'sqffile.dart';
import 'homeScren.dart';

class SigninPage extends StatefulWidget {
  final List<User>? userList;

  const SigninPage({Key? key, this.userList}) : super(key: key);

  @override
  _SigninPageState createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false; // Track password visibility

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  void _signIn(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final enteredEmail = _controllerEmail.text;
      final enteredPassword = _controllerPassword.text;

      // Check if the entered email and password match any user in the database
      final matchingUser = await DBManager.instance.findUser(enteredEmail, enteredPassword);

      if (matchingUser != null) {
        // Valid credentials, navigate to the home screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BakeryPage()),
        );
      } else {
        // Invalid credentials, show an error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Invalid email or password', style: TextStyle(color: Colors.red)),
          ),
        );
      }
    }
  }

  void _signUp() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpPage()));
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width; // Get the screen width

    return Scaffold(
      appBar: AppBar(
        title: Text('Tasty Food :)'),
      ),
      body: Align(
        alignment: Alignment.centerLeft, // Align the form to the left side
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Align form elements to the left
              children: [
                CircleAvatar(
                  radius: 40.0,
                  backgroundImage: AssetImage('images/logo.jpg'),
                ),
                SizedBox(height: 20.0),
                SizedBox(
                  width:400, // 4 cm converted to millimeters
                  child: TextFormField(
                    controller: _controllerEmail,
                    validator: (value) => _validateEmail(value),
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(
                      fontSize: 24.0, // Increase the font size
                      color: Colors.blue.shade900,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Enter your email (e.g. someone@gmail.com)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                SizedBox(
                  width: 400, // 4 cm converted to millimeters
                  child: TextFormField(
                    controller: _controllerPassword,
                    validator: (value) => _validatePassword(value),
                    keyboardType: TextInputType.text,
                    obscureText: !_isPasswordVisible, // Hide/show password based on _isPasswordVisible
                    style: TextStyle(
                      fontSize: 24.0, // Increase the font size
                      color: Colors.blue.shade900,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter password (min. 5 characters)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      // Add the eye icon for toggling password visibility
                      suffixIcon: GestureDetector(
                        onTap: _togglePasswordVisibility,
                        child: Icon(
                          _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => _signIn(context),
                      child: Text('Sign In'),
                      style: ButtonStyle(
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        padding: MaterialStateProperty.all(
                          EdgeInsets.symmetric(vertical: 16.0, horizontal: 37.0),
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    TextButton(
                      onPressed: _signUp,
                      child: Text(
                        'Create New Account',
                        style: TextStyle(
                          color: Colors.blue, // Use blue color for the link
                          decoration: TextDecoration.underline, // Add an underline to mimic a link
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _validateEmail(String? value) {
    if (value!.isEmpty) {
      return 'Email is required';
    } else if (!value.contains('@') || !value.contains('.')) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value!.isEmpty) {
      return 'Password is required';
    } else if (value.length < 5) {
      return 'Password should be at least 5 characters long';
    }
    return null;
  }
}
