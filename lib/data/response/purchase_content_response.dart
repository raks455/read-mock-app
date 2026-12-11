// To parse this JSON data, do
//
//     final purchaseContentResponse = purchaseContentResponseFromJson(jsonString);

import 'dart:convert';

PurchaseContentResponse purchaseContentResponseFromJson(String str) =>
    PurchaseContentResponse.fromJson(json.decode(str));

String purchaseContentResponseToJson(PurchaseContentResponse data) =>
    json.encode(data.toJson());

class PurchaseContentResponse {
  int? id;
  List<Item>? items;
  double? amount;
  String? status;
  DateTime? createdAt;

  PurchaseContentResponse({
    this.id,
    this.items,
    this.amount,
    this.status,
    this.createdAt,
  });

  factory PurchaseContentResponse.fromJson(Map<String, dynamic> json) =>
      PurchaseContentResponse(
        id: json["id"],
        items: json["items"] == null
            ? []
            : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
        amount: double.tryParse(json["amount"].toString()),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
        "amount": amount,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
      };
}

class Item {
  int? id;
  String? itemType;
  int? transaction;
  List<dynamic>? modelSets;
  List<dynamic>? modelSetBundles;
  List<int>? contents;

  Item({
    this.id,
    this.itemType,
    this.transaction,
    this.modelSets,
    this.modelSetBundles,
    this.contents,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        itemType: json["item_type"],
        transaction: json["transaction"],
        modelSets: json["model_sets"] == null
            ? []
            : List<dynamic>.from(json["model_sets"]!.map((x) => x)),
        modelSetBundles: json["model_set_bundles"] == null
            ? []
            : List<dynamic>.from(json["model_set_bundles"]!.map((x) => x)),
        contents: json["contents"] == null
            ? []
            : List<int>.from(json["contents"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "item_type": itemType,
        "transaction": transaction,
        "model_sets": modelSets == null
            ? []
            : List<dynamic>.from(modelSets!.map((x) => x)),
        "model_set_bundles": modelSetBundles == null
            ? []
            : List<dynamic>.from(modelSetBundles!.map((x) => x)),
        "contents":
            contents == null ? [] : List<dynamic>.from(contents!.map((x) => x)),
      };
}
