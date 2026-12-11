import 'dart:convert';

import 'package:readmock/domain/model/modelset.dart';

CourseContent courseContentFromJson(String str) =>
    CourseContent.fromJson(json.decode(str));

String courseContentToJson(CourseContent data) => json.encode(data.toJson());

class CourseContent {
  int? id;
  String? thumbnail;
  String? contentType;
  bool? isFree;
  String? title;
  String? details;
  String? file;
  double? price;
  int? category;
  bool? isPurchased;
  PurchaseMeta? meta;

  CourseContent(
      {this.id,
      this.thumbnail,
      this.contentType,
      this.isFree,
      this.title,
      this.details,
      this.file,
      this.price,
      this.category,
      this.isPurchased,
      this.meta});

  factory CourseContent.fromJson(Map<String, dynamic> json) => CourseContent(
        id: json["id"],
        thumbnail: json["thumbnail"],
        contentType: json["content_type"],
        isFree: json["is_free"],
        title: json["title"],
        details: json["details"],
        file: json["file"],
        price: json["price"],
        category: json["category"],
        isPurchased: json["is_purchased"],
        meta: json["meta"] == null ? null : PurchaseMeta.fromJson(json["meta"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "thumbnail": thumbnail,
        "content_type": contentType,
        "is_free": isFree,
        "title": title,
        "details": details,
        "file": file,
        "price": price,
        "category": category,
        "is_purchased": isPurchased,
      };
}
