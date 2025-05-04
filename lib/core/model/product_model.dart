import 'dart:convert';

import 'package:arafat/core/model/product_varients_model.dart';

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

  ProductModel(
      {required this.displayName,
      required this.id,
      required this.unitOfMeasure,
      required this.variantsCount,
      required this.productVariants,
      required this.unitsMulti,
      required this.imageDisplay,
      required this.listPrice,
      required this.price,
      required this.unitOfMeasureId});

  factory ProductModel.fromJson(Map<String, dynamic> json, flag) {
    if (flag == true) {
      return ProductModel(
          unitsMulti: json["units_multi"],
          unitOfMeasure: json["unit_of_measure"],
          variantsCount: json["variants_count"],
          unitOfMeasureId: json["unit_of_measure_id"],
          productVariants: json["variants"],
          displayName: json["name"],
          listPrice: json["price_list"] == null ? 0.0 : json["price_list"],
          id: json["id"],
          price: json["price"],
          imageDisplay: json["image"] != false ? json["image"].toString() : "");
    } else {
      return ProductModel(
          unitsMulti: json["units_multi"],
          unitOfMeasure: json["unit_of_measure"],
          variantsCount: json["variants_count"],
          productVariants: "",
          displayName: json["name"],
          listPrice: json["list_price"],
          id: json["id"],
          unitOfMeasureId: json["unit_of_measure_id"],
          price: json["uom_id"][0],
          imageDisplay: json["image"] != false ? json["image"].toString() : "");
    }
  }
}

// class ProductModel {
//   late String displayName;
//   late int id;
//   late String imageDisplay;
//   late double listPrice;
//   late double price;
//   late bool unitsMulti;
//   late int count = 0;
//   late int variantsCount;
//   var productVariants;
//   late int unitOfMeasureId;
//   late String unitOfMeasure;
//
//   ProductModel({
//     required this.displayName,
//     required this.id,
//     required this.unitOfMeasure,
//     required this.variantsCount,
//     required this.productVariants,
//     required this.unitsMulti,
//     required this.imageDisplay,
//     required this.listPrice,
//     required this.price,
//     required this.unitOfMeasureId,
//   });
//
//   factory ProductModel.fromJson(Map<String, dynamic> json, flag) {
//     if (flag == true) {
//       return ProductModel(
//         unitsMulti: json["units_multi"] ?? false,
//         unitOfMeasure: json["unit_of_measure"] ?? "",
//         variantsCount: json["variants_count"] ?? 0,
//         unitOfMeasureId: json["unit_of_measure_id"] ?? 0,
//         productVariants: json["variants"] ?? [],
//         displayName: json["name"] ?? "",
//         listPrice: (json["price_list"] ?? 0.0).toDouble(),
//         id: json["id"] ?? 0,
//         price: (json["price"] ?? 0.0).toDouble(),
//         imageDisplay: json["image"] != false ? json["image"].toString() : "",
//       );
//     } else {
//       return ProductModel(
//         unitsMulti: json["units_multi"] ?? false,
//         unitOfMeasure: json["unit_of_measure"] ?? "",
//         variantsCount: json["variants_count"] ?? 0,
//         productVariants: "",
//         displayName: json["name"] ?? "",
//         listPrice: (json["list_price"] ?? 0.0).toDouble(),
//         id: json["id"] ?? 0,
//         unitOfMeasureId: json["unit_of_measure_id"] ?? 0,
//         price: json["uom_id"] != null && json["uom_id"].isNotEmpty
//             ? (json["uom_id"][0]).toDouble()
//             : 0.0,
//         imageDisplay: json["image"] != false ? json["image"].toString() : "",
//       );
//     }
//   }
// }

// // ✅ دالة getSubSubItemByDiscount متوافقة مع البيانات الحالية
// getSubSubItemByDiscount() async {
//   List<ProductModel> listItem = [];
//   var response = await ServicesHandler().getService(
//     urlSuffix: "get_product?discount=1",
//   );
//   print(response);
//   if (response["result"] != null) {
//     response["result"].forEach((v) {
//       if (v != null && v is List && v.length >= 2) {
//         Map<String, dynamic> productMap = {
//           'id': v[0],
//           'name': v[1],
//           'units_multi': false,         // ✅ قيم افتراضية
//           'unit_of_measure': "",
//           'variants_count': 0,
//           'unit_of_measure_id': 0,
//           'variants': [],
//           'price_list': 0.0,
//           'price': 0.0,
//           'image': "",
//         };
//         try {
//           ProductModel productModel = ProductModel.fromJson(productMap, true);
//           listItem.add(productModel);
//         } catch (e) {
//           print("❌ Error creating ProductModel: $e");
//         }
//       }
//     });
//   } else {
//     print("❌ Error: No result found in response.");
//   }
//   return listItem;
// }

