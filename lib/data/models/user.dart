class User {
  final int? id;
  final String name;
  final String email;
  final String password;
   User({this.id, required this.name, required this.email, required this.password});
   Map<String, dynamic> toMap() => {
    'id': id, 'name': name, 'email': email, 'password': password,
  };
  factory User.fromMap(Map<String, dynamic> m) => User(
    id: m['id'] as int?,
    name: m['name'] as String,
    email: m['email'] as String,
    password: m['password'] as String,
  );
}