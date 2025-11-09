
class User {
  final String email;
  final String password;

  User(this.email, this.password);

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      map['email'],
      map['password'],
    );
  }
}
