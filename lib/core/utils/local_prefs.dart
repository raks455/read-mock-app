import 'dart:convert';

import 'package:readmock/domain/model/category.dart';
import 'package:readmock/domain/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constant/globals.dart';

class LocalPrefs {
  //singleton

  SharedPreferences sharedPreferences;
  LocalPrefs({required this.sharedPreferences});
  Future<String?> getAccessToken() async {
    return sharedPreferences.getString(Globals.accessToken) ?? '';
  }

  Future<void> clearAllData() async {
    sharedPreferences.clear();
  }

  Future<String?> getRefreshToken() {
    // TODO: implement getRefreshToken
    throw UnimplementedError();
  }

  Future<String?> getUsername() async {
    String? username = sharedPreferences.getString(Globals.username);
    return username;
  }

  Future<String?> getCurrentLoginEmail() async {
    String? username = sharedPreferences.getString(Globals.email);
    return username;
  }

  //GetCategory
  Future<List<String>?> getCategory() async {
    List<String>? category = sharedPreferences.getStringList(Globals.category);
    return category ?? [];
  }

  Future<void> saveAccessToken(String accessToken) async {
    sharedPreferences.setString(Globals.accessToken, accessToken);
  }

  //Save User
  Future<void> saveUser(User user) async {
    sharedPreferences.setString(Globals.user, jsonEncode(user.toJson()));
  }

  //Get User
  Future<User?> getUser() async {
    String? userString = sharedPreferences.getString(Globals.user);
    if (userString != null) {
      return User.fromJson(jsonDecode(userString));
    } else {
      return null;
    }
  }

  Future<void> saveCurrentLoginEmail(String email) async {
    sharedPreferences.setString(Globals.email, email);
  }

  Future<void> saveUsername(String username) async {
    sharedPreferences.setString(Globals.username, username);
  }

  Future<void> saveOnBoarded() async {
    sharedPreferences.setBool(Globals.onBoarded, true);
  }

  //SetCategory
  Future<void> saveCategory(List<String> category) async {
    sharedPreferences.setStringList(Globals.category, category);
  }

  //Clear all data
  Future<void> clearAll() async {
    sharedPreferences.clear();
  }

  //Save Exam Category
  Future<void> saveExamCategory(ExamCategory examCategory) async {
    sharedPreferences.setString(
        Globals.examCategoryKey, jsonEncode(examCategory.toJson()));
  }

  //Get Exam Category
  Future<ExamCategory?> getExamCategory() async {
    String? examCategoryString =
        sharedPreferences.getString(Globals.examCategoryKey);
    if (examCategoryString != null) {
      return ExamCategory.fromJson(jsonDecode(examCategoryString));
    } else {
      return null;
    }
  }
}
