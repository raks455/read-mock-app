import 'dart:convert';

import 'package:readmock/domain/model/category.dart';

List<Notice> noticeFromJson(String str) =>
    List<Notice>.from(json.decode(str).map((x) => Notice.fromJson(x)));

String noticeToJson(List<Notice> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Notice {
  int? id;
  String? thumbnail;
  String? title;
  ExamCategory? category;
  String? description;
  String? content;
  DateTime? createdAt;

  Notice({
    this.id,
    this.thumbnail,
    this.title,
    this.category,
    this.description,
    this.content,
    this.createdAt,
  });

  factory Notice.fromJson(Map<String, dynamic> json) => Notice(
        id: json["id"],
        thumbnail: json["thumbnail"],
        title: json["title"],
        category: json["category"] == null
            ? null
            : ExamCategory.fromJson(json["category"]),
        description: json["description"],
        content: json["content"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "thumbnail": thumbnail,
        "title": title,
        "category": category?.toJson(),
        "description": description,
        "content": content,
        "created_at": createdAt?.toIso8601String(),
      };
}
