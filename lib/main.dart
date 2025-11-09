import 'package:flutter/material.dart';
import 'package:project01/screens/dbmanager.dart';
import 'package:project01/screens/splash.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBManager.instance.initDatabase();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bakery App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: const splash(),
    );

  }
}
