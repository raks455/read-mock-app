// To parse this JSON data, do
//
//     final modelSetBundle = modelSetBundleFromJson(jsonString);

import 'dart:convert';

import 'category.dart';

List<ModelSetBundle> modelSetBundleFromJson(String str) =>
    List<ModelSetBundle>.from(
        json.decode(str).map((x) => ModelSetBundle.fromJson(x)));

String modelSetBundleToJson(List<ModelSetBundle> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModelSetBundle {
  int? id;
  String? title;
  double? price;
  bool isPurchase;

  ExamCategory? category;
  List<ModelSet>? modelSets;
  PurchaseMeta? bundleMetaData;
  Overview? overview;

  ModelSetBundle(
      {this.id,
      this.title,
      this.price,
      this.category,
      this.modelSets,
      required this.isPurchase,
      this.bundleMetaData,
      this.overview});

  factory ModelSetBundle.fromJson(Map<String, dynamic> json) => ModelSetBundle(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        isPurchase: json["is_purchased"],
        overview: json["overview"] == null
            ? null
            : Overview.fromJson(json["overview"]),
        category: json["category"] == null
            ? null
            : ExamCategory.fromJson(json["category"]),
        bundleMetaData:
            json["meta"] == null ? null : PurchaseMeta.fromJson(json["meta"]),
        modelSets: json["model_sets"] == null
            ? []
            : List<ModelSet>.from(
                json["model_sets"]!.map((x) => ModelSet.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "price": price,
        "category": category,
        "is_purchase": isPurchase,
        "model_sets": modelSets == null
            ? []
            : List<dynamic>.from(modelSets!.map((x) => x.toJson())),
      };
}

class PurchaseMeta {
  int? id;
  String? fullName;
  String? email;
  String? phone;
  String? address;
  String? voucher;
  String? status;
  double? amount;
  String? verifiedAt;
  String? createdAt;

  PurchaseMeta({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.address,
    this.voucher,
    this.status,
    this.amount,
    this.verifiedAt,
    this.createdAt,
  });

  factory PurchaseMeta.fromJson(Map<String, dynamic> json) => PurchaseMeta(
        id: json["id"],
        fullName: json["full_name"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
        voucher: json["voucher"],
        status: json["status"],
        amount: json["amount"],
        verifiedAt: json["verified_at"],
        createdAt: json["created_at"],
      );
}

class ModelSet {
  int? id;
  String? title;
  bool? isFree;
  int? totalQuestions;
  int? totalMarks;
  bool? isAttempted;
  int? totalAttempted;

  ModelSet({
    this.id,
    this.title,
    this.isFree,
    this.totalQuestions,
    this.totalMarks,
    this.isAttempted,
    this.totalAttempted,
  });

  factory ModelSet.fromJson(Map<String, dynamic> json) => ModelSet(
        id: json["id"],
        title: json["title"],
        isFree: json["is_free"],
        totalQuestions: json["total_questions"],
        totalMarks: json["total_marks"],
        isAttempted: json["is_attempted"],
        totalAttempted: json["total_attempted"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "is_free": isFree,
        "total_questions": totalQuestions,
        "total_marks": totalMarks,
        "is_attempted": isAttempted,
        "total_attempted": totalAttempted,
      };
}

class Overview {
  int? id;
  String? title;
  String? content;
  List<Faq>? faqs;

  Overview({
    this.id,
    this.title,
    this.content,
    this.faqs,
  });

  factory Overview.fromJson(Map<String, dynamic> json) => Overview(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        faqs: json["faqs"] == null
            ? []
            : List<Faq>.from(json["faqs"]!.map((x) => Faq.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "content": content,
        "faqs": faqs == null
            ? []
            : List<dynamic>.from(faqs!.map((x) => x.toJson())),
      };
}

class Faq {
  int? id;
  String? question;
  String? answer;

  Faq({
    this.id,
    this.question,
    this.answer,
  });

  factory Faq.fromJson(Map<String, dynamic> json) => Faq(
        id: json["id"],
        question: json["question"],
        answer: json["answer"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question": question,
        "answer": answer,
      };
}
