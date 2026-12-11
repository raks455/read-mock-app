// To parse this JSON data, do
//
//     final categoryDetails = categoryDetailsFromJson(jsonString);

import 'dart:convert';

CategoryDetails categoryDetailsFromJson(String str) =>
    CategoryDetails.fromJson(json.decode(str));

String categoryDetailsToJson(CategoryDetails data) =>
    json.encode(data.toJson());

class CategoryDetails {
  int? id;
  dynamic parent;
  String? title;
  String? icon;
  String? description;
  List<Banner>? banners;

  CategoryDetails({
    this.id,
    this.parent,
    this.title,
    this.icon,
    this.description,
    this.banners,
  });

  factory CategoryDetails.fromJson(Map<String, dynamic> json) =>
      CategoryDetails(
        id: json["id"],
        parent: json["parent"],
        title: json["title"],
        icon: json["icon"],
        description: json["description"],
        banners: json["banners"] == null
            ? []
            : List<Banner>.from(
                json["banners"]!.map((x) => Banner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "parent": parent,
        "title": title,
        "icon": icon,
        "description": description,
        "banners": banners == null
            ? []
            : List<dynamic>.from(banners!.map((x) => x.toJson())),
      };

  //Empty constructor

  CategoryDetails.empty() {
    id = 0;
    parent = null;
    title = null;
    icon = "";
    description = "";
    banners = null;
  }
}

class Banner {
  String? title;
  String? link;
  String? image;

  Banner({
    this.title,
    this.link,
    this.image,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
        title: json["title"],
        link: json["link"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "link": link,
        "image": image,
      };
}
