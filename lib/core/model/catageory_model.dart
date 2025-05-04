import 'dart:convert';
import 'dart:typed_data';

import 'package:arafat/core/model/product_local_lite.dart';

class CatModel {
  late String displayName;
  late int id;
  late var imageDisplay;

  CatModel(
      {required this.displayName,
      required this.id,
      required this.imageDisplay});

  factory CatModel.fromJson(Map<String, dynamic> json) {
    return CatModel(
        displayName: json["name"],
        id: json["id"],
        imageDisplay: json["image"] == false
            ? ""
            : Base64Decoder().convert(json["image"]));
  }
}

class ff {
  static Product? f;
}
