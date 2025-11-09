import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:project01/screens/sqffile.dart';

class DBManager {
  static final DBManager instance = DBManager._internal();
  late Database _database;
  DBManager._internal();

  Future<void> initDatabase() async {
    String dbPath = await getDatabasesPath();
    _database = await openDatabase(
      join(dbPath, 'user.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE user(email TEXT PRIMARY KEY, password TEXT)',
        );
      },
      version: 1,
    );
  }

  Future<void> addUser(User user) async {
    await _database.insert(
      'user',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<User>> loadStu() async {
    final List<Map<String, dynamic>> userlist = await _database.query('user');
    return List.generate(userlist.length, (index) {
      return User(
        userlist[index]['email'],
        userlist[index]['password'],
      );
    });
  }

  Future<void> updateUser(String oldEmail, String newEmail, String newPassword) async {
    await _database.update(
      'user',
      {'email': newEmail, 'password': newPassword},
      where: 'email = ?',
      whereArgs: [oldEmail],
    );
  }
  Future<User?> findUser(String email, String password) async {
    final List<Map<String, dynamic>> userList = await _database.query(
      'user',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (userList.isNotEmpty) {
      return User(
        userList[0]['email'],
        userList[0]['password'],
      );
    } else {
      return null; // No matching user found
    }
  }
  Future<void> deleteAllUsers() async {
    await _database.delete('user');
  }



  Future<void> deleteUser(String email) async {
    await _database.delete(
      'user',
      where: 'email = ?',
      whereArgs: [email],
    );
  }

}