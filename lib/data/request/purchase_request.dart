import 'dart:io';

class PurchaseRequest {
  String type;
  int categoryId;
  File image;
  String fullName;
  String email;
  String phone;
  String address;

  PurchaseRequest({
    required this.type,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
    required this.image,
    required this.categoryId,
  });
  //to map
  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "phone": phone,
        "address": address,
      };
}
