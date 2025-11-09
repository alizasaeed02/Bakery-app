import 'package:flutter/material.dart';
import 'package:project01/screens/signup.dart';
import 'package:project01/screens/dbmanager.dart';
import 'sqffile.dart';

class TablePage extends StatefulWidget {
  const TablePage({Key? key}) : super(key: key);

  @override
  _TablePageState createState() => _TablePageState();
}

class _TablePageState extends State<TablePage> {
  List<User>? _userList;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  User? _editingUser;

  void _loadUsers() async {
    _userList = await DBManager.instance.loadStu();
    setState(() {});
  }

  void _deleteUser(String email) async {
    await DBManager.instance.deleteUser(email);
    _loadUsers();
  }

  void _editUser(String oldEmail, String newEmail, String newPassword) async {
    await DBManager.instance.updateUser(oldEmail, newEmail, newPassword);
    _loadUsers();
  }

  Widget _displayUsers() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          DataColumn(label: Text('Email')),
          DataColumn(label: Text('Password')),
          DataColumn(label: Text('Actions')),
        ],
        rows: _userList?.map((user) {
          return DataRow(
            cells: [
              DataCell(Text(user.email)),
              DataCell(Text(user.password)),
              DataCell(Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _deleteUser(user.email);
                    },
                    child: Text('Delete'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _showEditDialog(user);
                    },
                    child: Text('Edit'),
                  ),
                ],
              )),
            ],
          );
        }).toList() ??
            [],
      ),
    );
  }

  void _addUser() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignUpPage()),
    ).then((_) {
      _loadUsers();
    });
  }

  void _showEditDialog(User user) {
    emailController.text = user.email;
    passwordController.text = user.password;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit User'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(labelText: 'Password'),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                _editUser(user.email, emailController.text, passwordController.text);
                Navigator.of(context).pop();
              },
              child: Text('Save'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Table'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: _displayUsers(),
        ),
      ),
      floatingActionButton: ElevatedButton(
        onPressed: _addUser,
        child: Text('ADD'),
      ),
    );
  }
}
