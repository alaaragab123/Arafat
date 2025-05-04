import 'dart:convert';


class SubDepModel {
  late String displayName;
  late String id;
  late var imageDisply;

  SubDepModel({required this.displayName, required this.id,
    required this.imageDisply });

  factory SubDepModel.fromJson(Map<String, dynamic> json){
    print(json["image_medium"]);
    var iimage;
    if (json["image_medium"] != null || json["image_medium"] != false) {
      String imageJson = json["mage_medium"].toString();
      iimage = Base64Decoder().convert(imageJson);
    }
    return SubDepModel(displayName: json["name"], id: json["id"].toString(),
        imageDisply: json["image_medium"] != false ? Base64Decoder().convert(
            json["image_medium"]) : "");
  }
}