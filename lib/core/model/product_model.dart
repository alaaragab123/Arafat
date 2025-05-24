import 'dart:convert';


class ProductModel {
  late String displayName;
  late int id;
  late String imageDisplay;
  late double listPrice;
  late double price;
  late bool unitsMulti;
  late int count = 0;

  late int variantsCount;
  var productVariants;
  late int unitOfMeasureId;
  late String unitOfMeasure;

  ProductModel({
    required this.displayName,
    required this.id,
    required this.unitOfMeasure,
    required this.variantsCount,
    required this.productVariants,
    required this.unitsMulti,
    required this.imageDisplay,
    required this.listPrice,
    required this.price,
    required this.unitOfMeasureId,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json, flag) {
    // تحويل آمن لقيمة units_multi إلى bool
    bool parseUnitsMulti(dynamic value) {
      if (value is bool) return value;
      if (value is int) return value == 1;
      return false;
    }

    if (flag == true) {
      return ProductModel(
        unitsMulti: parseUnitsMulti(json["units_multi"]),
        unitOfMeasure: json["unit_of_measure"] ?? "",
        variantsCount: json["variants_count"] ?? 0,
        unitOfMeasureId: json["unit_of_measure_id"] ?? 0,
        productVariants: json["variants"] ?? [],
        displayName: json["name"] ?? "",
        listPrice: (json["price_list"] ?? 0.0).toDouble(),
        id: json["id"] ?? 0,
        price: (json["price"] ?? 0.0).toDouble(),
        imageDisplay: json["image"] != false ? json["image"].toString() : "",
      );
    } else {
      return ProductModel(
        unitsMulti: parseUnitsMulti(json["units_multi"]),
        unitOfMeasure: json["unit_of_measure"] ?? "",
        variantsCount: json["variants_count"] ?? 0,
        productVariants: "",
        displayName: json["name"] ?? "",
        listPrice: (json["list_price"] ?? 0.0).toDouble(),
        id: json["id"] ?? 0,
        unitOfMeasureId: json["unit_of_measure_id"] ?? 0,
        price: json["uom_id"] != null && json["uom_id"].isNotEmpty
            ? (json["uom_id"][0]).toDouble()
            : 0.0,
        imageDisplay: json["image"] != false ? json["image"].toString() : "",
      );
    }
  }
}
