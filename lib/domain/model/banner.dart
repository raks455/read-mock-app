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
