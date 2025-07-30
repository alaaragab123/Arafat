import 'dart:convert';
import 'dart:typed_data';

class ProductVarints {
  late String displayName;
  late int id;
  var imageDisplay;
  late int listPrice;
  late double price;
  late String des;
  late double qtyAvailable; // ✅ تم تحويله من String إلى double
  late double limitOnHandQuantity; // ✅ تمت إضافتها
  late String unitOfMeasure;
  late int unitOfMeasureId;

  ProductVarints({
    required this.des,
    required this.listPrice,
    required this.price,
    required this.id,
    required this.imageDisplay,
    required this.displayName,
    required this.qtyAvailable,
    required this.limitOnHandQuantity,
    required this.unitOfMeasure,
    required this.unitOfMeasureId,
  });

  factory ProductVarints.fromJson(Map<String, dynamic> json, dynamic image) {
    return ProductVarints(
      des: json["description"] != false ? json["description"] : "",
      listPrice: (json["price_list"] ?? 0).toInt(),
      price: (json["price"] ?? 0.0).toDouble(),
      id: json["id"] ?? 0,
      imageDisplay: image != "" ? image : "",
      displayName: json["display_name"] ?? "",
      qtyAvailable: (json["qty_available"] ?? 0.0).toDouble(),
      limitOnHandQuantity: (json["limit on hand quantity"] ?? 0.0).toDouble(),
      unitOfMeasure: json["unit_of_measure"] ?? "",
      unitOfMeasureId: json["unit_of_measure_id"] ?? 0,
    );
  }
}

class ProductPrice {
  late double price;
  late String unit;
  late int counter = 4;
  late int id;
  late double pricelist1;

  ProductPrice({
    required this.id,
    required this.counter,
    required this.price,
    required this.unit,
    required this.pricelist1,
  });

  factory ProductPrice.fromJson(Map<String, dynamic> json) {
    return ProductPrice(
      id: json["id"],
      price: (json["price"] ?? 0.0).toDouble(),
      counter: 0,
      unit: json["name"] ?? "",
      pricelist1: (json["price_list_1"] ?? 0.0).toDouble(),
    );
  }
}
