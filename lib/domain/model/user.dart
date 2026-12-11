class User {
  String email;
  String fullName;
  String username;

  User({
    required this.email,
    required this.fullName,
    required this.username,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        email: json["email"],
        fullName: json["full_name"] ?? '',
        username: json["username"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "full_name": fullName,
        "username": username,
      };
}
