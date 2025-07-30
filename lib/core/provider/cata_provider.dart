import 'package:arafat/core/model/discount_sheet_model.dart';
import 'package:arafat/core/network/remote/serviceshandler.dart';
import 'package:flutter/cupertino.dart';
import 'package:arafat/core/data/cata_data.dart';
import 'package:arafat/core/model/catageory_model.dart';
import 'package:arafat/core/model/last_order_model.dart';
import 'package:arafat/core/model/line_model.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/model/subdepmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CatProvider extends ChangeNotifier {
  late ProviderGeneralState<List<CatModel>> listCatGeneralState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<SubDepModel>> listSubGeneralState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<CatModel>> listPromoGeneralState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<ProductModel>> listproductState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<ProductVarints>> listproductStatevar =
  ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<SubDepModel>> listCompanyState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<ProductPrice>> listProductPrice =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<LastOrderModel>> listLastOrder =
      ProviderGeneralState(waiting: true);
  CatData catData = CatData();
  late ProviderGeneralState<List<Product>> listCartState =
      ProviderGeneralState(waiting: true);

  addCart(Product product) async {
    try {
      await catData.addToCart(product);
      notifyListeners();
    } catch (ex) {
      rethrow;
    }
  }

  late int cartlength = 0;
  lengthCart(index) {
    if (index == true) {
      cartlength++;
    } else {
      cartlength--;
    }
    notifyListeners();
  }

  Future<Product?> getProductByIdCart(id) async {
    try {
      var prodcut = await catData.getProductById(id);
      //   await catData.getProductById(id);
      return prodcut;
    } catch (ex) {
      rethrow;
    }
  }

  getCompany(String id) async {
    listCompanyState = ProviderGeneralState(waiting: true);
    List<SubDepModel> getCompanyList = [];
    setWaiting(listCompanyState);
    getCompanyList = await catData.getCompany(id);
    listCompanyState =
        ProviderGeneralState(data: getCompanyList, hasData: true);
    notifyListeners();
  }
  List<DiscountSheetModel> discountList = [];
  ProviderGeneralState<List<DiscountSheetModel>> discountState = ProviderGeneralState(waiting: false);

  Future<void> getDiscountSheet() async {
    discountState = ProviderGeneralState(waiting: true);
    notifyListeners();

    try {
      var response = await ServicesHandler().getService(
        urlSuffix: "get_discount_sheet",
      );

      List<DiscountSheetModel> loadedDiscounts = [];

      for (var item in response["result"]) {
        loadedDiscounts.add(DiscountSheetModel.fromJson(item));
      }

      discountList = loadedDiscounts;

      discountState = ProviderGeneralState(
        data: discountList,
        hasData: true,
      );
    } catch (e) {
      discountState = ProviderGeneralState(
        error: e.toString(),
        hasError: true,
      );
    }

    notifyListeners();
  }

  addCounter(index, ca) {
    switch (ca) {
      case 0:
        listproductState.data![index].count++;
        break;

      case 1:
//        listproductState.data![index].count++;
        listProductPrice.data![index].counter++;
        break;
    }

    //print(listProductPrice.data![index].counter++);
    notifyListeners();
  }

  minCounter(index, casee) {
    switch (casee) {
      case 0:
        if (listproductState.data![index].count > 0) {
          listproductState.data![index].count--;
          notifyListeners();
        }
        break;
      case 1:
        if (listProductPrice.data![index].counter > 0) {
          listProductPrice.data![index].counter--;
          listproductState.data![index].count--;
          notifyListeners();
        }
        break;
    }
  }

  deleteCart(id) async {
    try {
      await catData.deleteCart(id);
      notifyListeners();
    } catch (ex) {
      rethrow;
    }
  }

  updateCart(Product product) async {
    try {
      await catData.updateCart(product);
      notifyListeners();
    } catch (ex) {
      rethrow;
    }
  }

  double finalPrice = 0;
  double finalPriceList = 0;
  price() {
    finalPrice = 0;
    finalPriceList = 0;
    for (int i = 0; i < listCartState.data!.length; i++) {
      //Map productId={"product_id":listCartState.data![i].id.toString(),"product_uom_qty":listCartState.data![i].count.toString()};
      finalPrice = finalPrice.toDouble() +
          (listCartState.data![i].count * listCartState.data![i].price);
      print("${finalPriceList} finalPriceList");
      print(listCartState.data![i].listPrice);
      finalPriceList = finalPriceList.toDouble() +
          (listCartState.data![i].count * listCartState.data![i].listPrice);
    }
  }

  addPrice(price) {
    finalPrice = finalPrice + price;
    print(finalPrice);
    notifyListeners();
  }

  minsPrice(price) {
    finalPrice = finalPrice - price;
    print("ffffffff");
    if (finalPrice < 0) {
      print("ffffffff");
      finalPrice = 0;
    }
    notifyListeners();
  }
  double getDiscountPercentage(double total, List<DiscountSheetModel> discountList) {
    for (var sheet in discountList) {
      if (total >= sheet.amountFrom && total <= sheet.amountTo) {
        return sheet.percentage;
      }
    }

    // لو السعر أكبر من كل الشرائح، نستخدم آخر شريحة
    if (discountList.isNotEmpty && total > discountList.last.amountTo) {
      return discountList.last.percentage;
    }

    return 0.0;
  }

  salesOrder(idUser, deliveryCost, deliveryItem) async {
    try {
      List<String> cartSales = [];

      // 1. حساب إجمالي الطلب قبل الخصم
      double totalBeforeDiscount = 0.0;
      for (int i = 0; i < listCartState.data!.length; i++) {
        double lineTotal = listCartState.data![i].price * listCartState.data![i].count;
        totalBeforeDiscount += lineTotal;
      }

      // 2. حساب نسبة الخصم على إجمالي الفاتورة
      double discountPercentage = getDiscountPercentage(totalBeforeDiscount, discountList);

      // 3. إضافة المنتجات مع نفس نسبة الخصم
      for (int i = 0; i < listCartState.data!.length; i++) {
        String productId =
            '{ "product_id" : ${listCartState.data![i].idProduct.toString()} ,'
            '"product_uom":${listCartState.data![i].unit.toString()},'
            '"product_uom_qty" : ${listCartState.data![i].count.toString()},'
            '"price_unit" : ${listCartState.data![i].price},'
            '"discount" : $discountPercentage }';

        cartSales.add(productId);
      }

      // 4. إضافة التوصيل كمنتج في order_line (بدون خصم)
      if (double.parse(deliveryCost) > 0) {
        String deliveryProduct =
            '{ "product_id" : ${deliveryItem.toString()} ,'
            '"product_uom": 1,'
            '"product_uom_qty" : 1,'
            '"price_unit" : ${double.parse(deliveryCost)},'
            '"discount" : 0 }';

        cartSales.add(deliveryProduct);
      }

      print("cartSales: $cartSales");
      print("cartdelivery cost: $deliveryCost");
      print("cartSales ثثث: $deliveryItem");

      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt("user_id");
      print("👤 current user_id: $userId");

      final response = await catData.salesOrder(idUser, cartSales, deliveryCost, deliveryItem, userId);

      if (response == 200) {
        listCartState.data = [];
        notifyListeners();
        catData.dropCart();
      }

      return 200;
    } catch (ex) {
      rethrow;
    }
  }



  getCart() async {
    List<Product> getCart = [];
    setWaiting(listCartState);
    getCart = await catData.getCart();
    listCartState = ProviderGeneralState(data: getCart, hasData: true);
    cartlength = listCartState.data!.length;
    price();

    notifyListeners();
  }

  getLastOrder() async {
    List<LastOrderModel> getLastOrder = [];
    setWaiting(listLastOrder);
    getLastOrder = await catData.getLastOder();
    listLastOrder = ProviderGeneralState(data: getLastOrder, hasData: true);
//getOrderDetails(0);
    notifyListeners();
  }

  late List<LineModel> lineModeList = [];
  getOrderDetails(index) {
    /* print("///////////////////////////////////");
    print(listLastOrder.data![index].lastLine.length);

    listLastOrder.data![index].lastLine.forEach((element) {
      LineModel lineModel = LineModel.fromJson(element);
      lineModeList.add(lineModel);
    });
    print(lineModeList);*/
  }

  getPromo() async {
    List<CatModel> getPromo = [];
    setWaiting(listPromoGeneralState);
    getPromo = await catData.getPromo();
    listPromoGeneralState = ProviderGeneralState(data: getPromo, hasData: true);
    notifyListeners();
  }

  getCat() async {
    List<CatModel> getCata = [];
    setWaiting(listCatGeneralState);
    getCata = await catData.getCat();
    listCatGeneralState = ProviderGeneralState(data: getCata, hasData: true);
    notifyListeners();
  }
  //   getProductsById(id) async {
  //   print(id);
  //   List<ProductModel> getProducts = [];
  //   setWaiting(listproductState);
  //   getProducts = await catData.getSubSubItemById(id);
  //   listproductState = ProviderGeneralState(data: getProducts, hasData: true);
  //   notifyListeners();
  // }
//===================================///
  getProductsById(id) async {
    print(id);
    List<ProductModel> getProducts = [];
    setWaiting(listproductState);
    getProducts = await catData.getSubSubItemById(id);
    listproductState = ProviderGeneralState(data: getProducts, hasData: true);
    notifyListeners();
  }
  //  getProductsByName(name, nameCata, userID) async {
  //   List<ProductModel> getProducts = [];
  //   listproductState = ProviderGeneralState(waiting: true);
  //   getProducts = await catData.getSubSubItemByName(name, nameCata, userID);
  //   listproductState = ProviderGeneralState(data: getProducts, hasData: true);
  //   notifyListeners();
  // }

  List<ProductVarints> variant = [];
  getVariants(index) {
    variant = [];

    for (int i = 0;
        i < listproductState.data![index].productVariants.length;
        i++) {
      ProductVarints productVarints = ProductVarints.fromJson(
          listproductState.data![index].productVariants[i],
          listproductState.data![index].imageDisplay);
      print(productVarints.listPrice);
      variant.add(productVarints);
    }
  }

  getProductPrice(name) async {
    List<ProductPrice> getProductPrice = [];
    setWaiting(listProductPrice);
    getProductPrice = await catData.getProductPrice(name.toString());
    listProductPrice =
        ProviderGeneralState(data: getProductPrice, hasData: true);
    notifyListeners();
  }

  getProductsByName(name, nameCata) async {
    print("=== from getProductsByName ===");
    print("name: $name");
    print("nameCata: $nameCata");
    List<ProductModel> getProducts = [];
    listproductState = ProviderGeneralState(waiting: true);
    getProducts = await catData.getSubSubItemByName( name, nameCata);
    listproductState = ProviderGeneralState(data: getProducts, hasData: true);
    notifyListeners();
  }

  getProductPromo() async {
    List<ProductModel> getProducts = [];
    setWaiting(listproductState);
    getProducts = await catData.getSubSubItemByDiscount();
    listproductState = ProviderGeneralState(data: getProducts, hasData: true);
    notifyListeners();
  }

  getSub(id) async {
    List<SubDepModel> getSubList = [];
    setWaiting(listCatGeneralState);
    getSubList = await catData.getSubCat(id);
    listSubGeneralState = ProviderGeneralState(data: getSubList, hasData: true);
    notifyListeners();
  }

  void setWaiting(ProviderGeneralState providerGeneralState) {
    providerGeneralState = ProviderGeneralState(waiting: true);
  }

  void refresh() {
    notifyListeners();
  }
}
