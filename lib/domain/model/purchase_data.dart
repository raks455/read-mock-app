import 'package:readmock/domain/model/modelset.dart';

class PurchaseData {
  String type;
  int? id;
  String? title;
  double? price;
  String? description;
  PurchaseMeta? bundleMetaData;

  PurchaseData(
      {this.id,
      this.title,
      this.price,
      this.description,
      required this.type,
      this.bundleMetaData});
}
