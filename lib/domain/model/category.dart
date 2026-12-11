class ExamCategory {
  int? id;
  String? title;
  String? icon;
  List<ExamCategory>? children;

  ExamCategory({
    this.id,
    this.title,
    this.icon,
    this.children,
  });

  factory ExamCategory.fromJson(Map<String, dynamic> json) => ExamCategory(
        id: json["id"],
        title: json["title"],
        icon: json["icon"],
        children: json["children"] == null
            ? []
            : List<ExamCategory>.from(
                json["children"]!.map((x) => ExamCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "icon": icon,
        "children": children == null
            ? []
            : List<dynamic>.from(children!.map((x) => x.toJson())),
      };
}
