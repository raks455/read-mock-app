import '../../domain/model/user.dart';

class LoginResponse {
  User? user;
  String? token;
  int? category;

  LoginResponse({
    this.user,
    this.token,
    this.category,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        token: json["token"],
        category: json["category"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "token": token,
        "category": category,
      };
}
