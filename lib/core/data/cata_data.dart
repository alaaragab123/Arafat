import 'package:arafat/core/model/catageory_model.dart';
import 'package:arafat/core/model/discount_sheet_model.dart';
import 'package:arafat/core/model/last_order_model.dart';
import 'package:arafat/core/model/line_Model.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/model/subdepmodel.dart';
import 'package:arafat/core/network/local/sqlite.dart';
import 'package:arafat/core/network/remote/serviceshandler.dart';
import 'package:flutter/material.dart';

import '../network/local/cache_helper.dart';

class CatData {
  ServicesHandler serviceHandler = ServicesHandler();
  SQLiteDbProvider sqLiteDbProvider = SQLiteDbProvider();
  getCart() async {
    try {
      List<Product> cart = [];
      cart = await sqLiteDbProvider.getAllProducts();
      return cart;
    } catch (ex) {
      rethrow;
    }
  }

  addToCart(Product product) async {
    try {
      await sqLiteDbProvider.insert(product);
    } catch (ex) {
      rethrow;
    }
  }

  Future<Product?> getProductById(id) async {
    try {
      var product = await sqLiteDbProvider.getProductById(id);
      print(product);
      return product;
    } catch (ex) {
      rethrow;
    }

    // cart   = await sqLiteDbProvider.getProductById(id);
  }

  updateCart(Product product) async {
    try {
      await sqLiteDbProvider.update(product);
    } catch (ex) {
      rethrow;
    }
  }

  dropCart() async {
    try {
      await sqLiteDbProvider.deleteAll();
    } catch (ex) {
      rethrow;
    }
  }

  deleteCart(int id) async {
    try {
      await sqLiteDbProvider.delete(id);
    } catch (ex) {
      rethrow;
    }
  }

  salesOrder(id, productId, deliveryItem, deliveryCost, userId) async {
    try {
      print(".......");
      print(deliveryCost);
      String userParam = (userId != null && userId != 0) ? "&user_id=${userId}" : "";


      var response = await ServicesHandler().getService(
          urlSuffix:
              'sales_order?name=${id.toString()}&order_line=${productId.toString()}$userParam');
      print(response);

      return 200;
    } catch (ex) {
      rethrow;
    }
  }

  getLastOder() async {
    try {
      List<LastOrderModel> lastOrderList = [];

      int id = await CacheHelper.getData(key: "id");
      print("customer_id: $id");
      var response = await ServicesHandler().getService(
        urlSuffix: "last/orders?csutomer_id=${id.toString()}",
      );
      print(response);
      response["result"].forEach((v) {
        List<LineModel> Lines = [];
        v["lines"].forEach((v) {
          LineModel lineModel = LineModel.fromJson(v);
          Lines.add(lineModel);
        });
        LastOrderModel lastOrderModel = LastOrderModel.fromJson(v, Lines);
        lastOrderList.add(lastOrderModel);
      });
      return lastOrderList;
    } catch (ex) {
      rethrow;
    }
  }

  getPromo() async {
    try {
      List<CatModel> offer = [];

      var response = await ServicesHandler().getService(
        urlSuffix: "offer",
      );
      print(response);
      response["result"].forEach((v) {
        CatModel catModel = CatModel.fromJson(v);
        offer.add(catModel);
      });
      return offer;
    } catch (ex) {
      rethrow;
    }
  }

  getCat() async {
    List<CatModel> listCat = [];

    var response = await ServicesHandler().getService(
      urlSuffix: "get_cat_main",
    );

    response["result"].forEach((v) {
      CatModel catModel = CatModel.fromJson(v);
      listCat.add(catModel);
    });
    return listCat;
  }

  getSubCat(id) async {
    try {
      List<SubDepModel> listSub = [];

      var response = await ServicesHandler().getService(
        urlSuffix: "get_cat_sup?ids=${id.toString()}",
      );

      response["result"].forEach((v) {
        SubDepModel subDepModel = SubDepModel.fromJson(v);
        listSub.add(subDepModel);
      });
      return listSub;
    } catch (ex) {
      rethrow;
    }
  }

  getSubSubItemById(id) async {
    List<ProductModel> listItem = [];
    print(id);
    var response = await ServicesHandler().getService(
      urlSuffix: "get_product?categ_id=${id.toString()}",
    );
    // var response = await ServicesHandler().getService(
    //   urlSuffix: "get_product?categ_id=${id.toString()}",
    // );
    print(response);
    response["result"].forEach((v) {
      print(v);

      if (v != null) {
        ProductModel productModel = ProductModel.fromJson(v, true);
        listItem.add(productModel);
      }
    });
    return listItem;
  }

  getSubSubItemByName(name, nameCata) async {
    print(name);
    List<ProductModel> listItem = [];
    var response = await ServicesHandler().getService(
      urlSuffix:
      "get_product?categ_id=${name.toString()}&mcateg_id=${nameCata.toString()}",
    );
    print('FromApi====================${response}');
    response["result"].forEach((v) {
      if (v != null) {
        ProductModel productModel = ProductModel.fromJson(v, true);
        print("//////////////////////////////////");
        print(productModel.productVariants);
        listItem.add(productModel);
      }
    });
    return listItem;
  }

  getProductPrice(String name) async {
    print("//////////////////////////////////////");
    print(name);
    List<ProductPrice> listItem = [];
    var response = await ServicesHandler().getService(
      urlSuffix: "product/uom/price?product_id=${name}",
    );
    response["result"].forEach((v) {
      if (v != null) {
        ProductPrice productPrice = ProductPrice.fromJson(v);
        listItem.add(productPrice);
      }
    });
    print(response);
    return listItem;
  }

  getCompany(String id) async {
    try {
      List<SubDepModel> listSub = [];

      var response = await ServicesHandler().getService(
        urlSuffix: "get_com?ids=${id.toString()}",
      );
      print(response);
      response["result"].forEach((v) {
        SubDepModel subDepModel = SubDepModel.fromJson(v);
        listSub.add(subDepModel);
      });
      return listSub;
    } catch (ex) {}
  }

  Future<List<DiscountSheetModel>> getDiscountSheet() async {
    try {
      List<DiscountSheetModel> list = [];

      var response = await ServicesHandler().getService(
        urlSuffix: "get_discount_sheet",
      );
      print(response);

      response["result"].forEach((v) {
        DiscountSheetModel model = DiscountSheetModel.fromJson(v);
        list.add(model);
      });

      return list;
    } catch (ex) {
      print("Error in getDiscountSheet: $ex");
      return [];
    }
  }


  getSubSubItemByDiscount() async {
    List<ProductModel> listItem = [];
    var response = await ServicesHandler().getService(
      urlSuffix: "get_product?discount=1",
    );
    print(response);
    response["result"].forEach((v) {
      if (v != null) {
        ProductModel productModel = ProductModel.fromJson(v, true);
        listItem.add(productModel);
      }
    });
    return listItem;
  }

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
}
