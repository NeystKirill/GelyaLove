class User {
  String username;
  String email;
  String password;

  User({required this.username, required this.email, required this.password});

  Map<String, dynamic> toJson() => {
    'username': username,
    'email': email,
    'password': password,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    username: json['username'],
    email: json['email'],
    password: json['password'],
  );
}
