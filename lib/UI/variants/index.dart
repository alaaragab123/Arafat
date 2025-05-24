import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/widget_global/product_widget.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import '../../core/model/catageory_model.dart';
import '../../core/model/product_local_lite.dart';
import '../../core/network/local/cache_helper.dart';
import '../../core/network/local/sqlite.dart';
import '../../core/reusaple_componant/custom_button.dart';
import '../../core/reusaple_componant/navigator.dart';
import '../../core/theme/app_colors.dart';
import '../view/auth/login.dart';
import '../view/cart/index.dart';

class VariantisIndex extends StatefulWidget {
  String name;
  int index;
  ProductModel productModel;
  VariantisIndex(
      {required this.productModel, required this.name, required this.index});
  @override
  VariantisIndexState createState() => VariantisIndexState();
}

class VariantisIndexState extends State<VariantisIndex> {
  @override
  void initState() {
    // TODO: implement initState

    ind();
    super.initState();
  }

  ind() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getProductPrice(widget.productModel!.id);
    validationService.getVariants(widget.index);
    validationService.getCart();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      floatingActionButton:
          Consumer<CatProvider>(builder: (context, provider, child) {
        return Container(
          color: AppColor.liteBlack,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.add_shopping_cart,
                      color: AppColor.white,
                    ),
                    textGlobalWhiteBold16(
                        context: context, text: provider.cartlength.toString()),
                  ],
                ),
                GestureDetector(
                    onTap: () {
                      AppNavigator.navigateTo(context, CartScreen());
                    },
                    child: textGlobalWhiteBold16(
                        context: context, text: " شوف السله")),
                //  textGlobalWhiteBold16(context: context,text:provider.listCartState.data!.length.toString() ),
                textGlobalWhiteBold16(
                    context: context, text: provider.finalPrice.toString()),
              ],
            ),
          ),
        );
      }),
      appBar: barPage(context, widget.name, 1),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: Consumer<CatProvider>(builder: (context, provider, child) {
        if (provider.variant.isNotEmpty && provider.listproductState != null) {
          return SizedBox(
              height: MediaQuery.of(context).size.height - 100,
              child: ListView.builder(
                  itemCount: provider.listProductPrice.data!.length,
                  itemBuilder: (BuildContext context, int index) {
                    return CartItem(
                        image: widget.productModel.imageDisplay,
                        cataModel: provider.variant[0],
                        index: index,
                        productPrice: provider.listProductPrice.data![index]);
                  }));
          // return GridView.builder(
          //   itemCount: provider.variant.length,
          //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //       crossAxisCount: 2),
          //   itemBuilder: (BuildContext context, int index) {
          //     return GestureDetector(
          //         onTap: () {
          //           final validationService =
          //               Provider.of<CatProvider>(context, listen: false);
          //            validationService.getProductPrice(provider.variant[index].id);
          //           bottomSheetVaritans(
          //               context: context,
          //               cataModel: widget.productModel,
          //               height: 300.0,
          //               image: widget.productModel.imageDisplay);
          //         },
          //         child: ProductWidget(
          //           cataModel: provider.variant[index],
          //           productModel: widget.productModel,
          //         ));
          //   },
          // );
        } else {
          return Container(
              height: MediaQuery.of(context).size.height,
              child: Center(
                child: textGlobalBlackBold25(
                    context: context, text: "لم تتوفر منتجات "),
              ));
        }
      }),
    );
  }
}

bottomSheetVaritans2(
    {required BuildContext context,
    required cataModel,
    required height,
    required index,
    required image}) {
  final validationService = Provider.of<CatProvider>(context, listen: false);
  validationService.getProductPrice(cataModel!.id);
  validationService.getVariants(index);
  validationService.getCart();
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      elevation: 0,
      barrierColor: Colors.black.withAlpha(1),
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
                height: MediaQuery.of(context).size.height - 200,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
                child: Center(
                  child: SingleChildScrollView(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                        height: MediaQuery.of(context).size.height - 300,
                        child: ListView.builder(
                            itemCount:
                                validationService.listProductPrice.data!.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CartItem(
                                  image: cataModel.imageDisplay,
                                  cataModel: cataModel,
                                  index: index,
                                  productPrice: validationService
                                      .listProductPrice.data![index]);
                            })),
                    Consumer<CatProvider>(builder: (context, provider, child) {
                      return Container(
                        color: AppColor.liteBlack,
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.add_shopping_cart,
                                    color: AppColor.white,
                                  ),
                                  textGlobalWhiteBold16(
                                      context: context,
                                      text: provider.cartlength.toString()),
                                ],
                              ),
                              GestureDetector(
                                  onTap: () {
                                    AppNavigator.navigateTo(
                                        context, CartScreen());
                                  },
                                  child: textGlobalWhiteBold16(
                                      context: context, text: " شوف السله")),
                              //  textGlobalWhiteBold16(context: context,text:provider.listCartState.data!.length.toString() ),
                              textGlobalWhiteBold16(
                                  context: context,
                                  text: provider.finalPrice.toString()),
                            ],
                          ),
                        ),
                      );
                    })
                  ])),
                )),
          ));
}

bottomSheetVaritans(
    {required BuildContext context,
    required cataModel,
    required height,
    required image}) {
  final validationService = Provider.of<CatProvider>(context, listen: false);
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      elevation: 0,
      barrierColor: Colors.black.withAlpha(1),
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
                height: MediaQuery.of(context).size.height - 200,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
                child: Center(
                  child: SingleChildScrollView(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                        height: MediaQuery.of(context).size.height - 300,
                        child: ListView.builder(
                            itemCount:
                                validationService.listProductPrice.data!.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CartItem(
                                  image: image,
                                  cataModel: cataModel,
                                  index: index,
                                  productPrice: validationService
                                      .listProductPrice.data![index]);
                            })),
                    Consumer<CatProvider>(builder: (context, provider, child) {
                      return Container(
                        color: AppColor.liteBlack,
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.add_shopping_cart,
                                    color: AppColor.white,
                                  ),
                                  textGlobalWhiteBold16(
                                      context: context,
                                      text: provider.cartlength.toString()),
                                ],
                              ),
                              GestureDetector(
                                  onTap: () {
                                    AppNavigator.navigateTo(
                                        context, CartScreen());
                                  },
                                  child: textGlobalWhiteBold16(
                                      context: context, text: " شوف السله")),
                              //  textGlobalWhiteBold16(context: context,text:provider.listCartState.data!.length.toString() ),
                              textGlobalWhiteBold16(
                                  context: context,
                                  text: provider.finalPrice.toString()),
                            ],
                          ),
                        ),
                      );
                    })
                  ])),
                )),
          ));
}

class CartItem extends StatelessWidget {
  ProductVarints? cataModel;

  ProductPrice productPrice;
  int index;
  String image;
  CartItem(
      {required this.image,
      required this.cataModel,
      required this.index,
      required this.productPrice});
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    // TODO: implement build
    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
          child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                cataModel?.imageDisplay,
                width: 140,
                height: 90,
              ),
              Column(
                children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width - 240,
                      child: textGlobalBlackBold16(
                          context: context,
                          text: productPrice.unit.toString())),
                  // textGlobalBlackBold16(
                  //     context: context,
                  //     text: "${productPrice.price.toString()}ج "),
                  productPrice.price != productPrice.pricelist1
                      ? Wrap(spacing: -15, children: [
                          textGlobalBlackBold16Line(
                              context: context,
                              text: "${productPrice.price.toString()} ج"),
                          textGlobalBlackBold16(
                              context: context,
                              text: "= ${productPrice.pricelist1.toString()} ج")
                        ])
                      : textGlobalBlackBold20(
                          context: context,
                          text: "= ${productPrice.price.toString()} ج"),
                ],
              ),
            ],
          ),
          Consumer<CatProvider>(builder: (context, provider, child) {
            if (provider.listproductState.hasData) {
              return Padding(
                padding: const EdgeInsets.all(35.0),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                              radius: 15,
                              backgroundColor: AppColor.greenColor,
                              child: IconButton(
                                onPressed: () async {
                                  if (CacheHelper.getData(key: "token") !=
                                      null) {
                                    final validationService =
                                        Provider.of<CatProvider>(context,
                                            listen: false);

                                    var product = await validationService
                                        .getProductByIdCart(int.parse(
                                            cataModel!.id.toString() +
                                                productPrice.id.toString()));
                                    print(int.parse(cataModel!.id.toString() +
                                        productPrice.id.toString()));
                                    provider.addCounter(index, 1);
                                    if (product == null) {
                                      validationService.addCart(Product(
                                          id: cataModel!.id,
                                          quantity: productPrice.unit,
                                          unit: productPrice.id,
                                          idProduct: cataModel!.id,
                                          listPrice: productPrice.pricelist1,
                                          count:
                                              1, //provider.listproductState.data![index].count,
                                          idApi: int.parse(
                                              cataModel!.id.toString() +
                                                  productPrice.id.toString()),
                                          name: cataModel!.displayName,
                                          time:
                                              DateTime.now().toIso8601String(),
                                          description: productPrice.unit,
                                          price: productPrice.price,
                                          image: cataModel!.imageDisplay
                                              .toString()));

                                      productPrice.price !=
                                              productPrice.pricelist1
                                          ? provider
                                              .addPrice(productPrice.pricelist1)
                                          : provider
                                              .addPrice(productPrice.price);
                                      // provider.notifyListeners();
                                      provider.lengthCart(true);
                                      //AppNavigator.navigateTo(context, CartScreen());
                                    } else {
                                      print(122);

                                      validationService.updateCart(Product(
                                          id: int.parse(
                                              cataModel!.id.toString() +
                                                  productPrice.id.toString()),
                                          quantity: productPrice.unit,
                                          listPrice: productPrice.pricelist1,
                                          count: ff.f!.count + 1,
                                          idProduct: cataModel!.id,
                                          idApi: int.parse(
                                              cataModel!.id.toString() +
                                                  productPrice.id.toString()),
                                          unit: productPrice.id,
                                          name: cataModel!.displayName,
                                          time:
                                              DateTime.now().toIso8601String(),
                                          description: "",
                                          price: productPrice.price,
                                          image: cataModel!.imageDisplay
                                              .toString()));
                                      productPrice.price !=
                                              productPrice.pricelist1
                                          ? provider
                                              .addPrice(productPrice.pricelist1)
                                          : provider
                                              .addPrice(productPrice.price);
//provider.lengthCart(true);
// provider.notifyListeners();
                                    }
                                    //    displaySnackBar(context, "تمت الاضافه");
                                  } else {
                                    AppNavigator.navigateTo(
                                        context, LoginScreen());
                                  }
                                },
                                iconSize: 10,
                                icon: Icon(Icons.add),
                                color: Colors.white,
                              )),
                          textGlobalBlackNormal16(
                              context: context,
                              text: validationService
                                  .listProductPrice.data![index].counter
                                  .toString()),
                          CircleAvatar(
                              radius: 15,
                              backgroundColor: AppColor.redColor,
                              child: IconButton(
                                onPressed: () async {
                                  if (provider.listProductPrice.data![index]
                                          .counter !=
                                      0) {
                                    provider.minsPrice(productPrice.price);
                                  }

                                  var product =
                                      await provider.getProductByIdCart(
                                          int.parse(cataModel!.id.toString() +
                                              productPrice.id.toString()));

                                  if (product != null) {
                                    validationService.minCounter(index, 1);
                                    int count = ff.f!.count;
                                    count = count - 1;

                                    if (count >= 1) {
                                      validationService.updateCart(Product(
                                          id: int.parse(
                                              cataModel!.id.toString() +
                                                  productPrice.id.toString()),
                                          quantity: productPrice.unit,
                                          count: count,
                                          unit: productPrice.id,
                                          idProduct: cataModel!.id,
                                          listPrice: productPrice.pricelist1,
                                          idApi: int.parse(
                                              cataModel!.id.toString() +
                                                  productPrice.id.toString()),
                                          name: cataModel!.displayName,
                                          time:
                                              DateTime.now().toIso8601String(),
                                          description: "",
                                          price: productPrice.price,
                                          image: cataModel!.imageDisplay
                                              .toString()));
                                    } else {
                                      await provider.deleteCart(ff.f!.id);
                                      provider.lengthCart(false);
                                    }
                                  }
                                },
                                iconSize: 10,
                                icon: Icon(Icons.minimize),
                                color: Colors.white,
                              ))
                        ],
                      ),
                    ]),
              );
            } else {
              return Container();
            }
          }),
          Divider(
            color: Colors.grey.shade100,
            thickness: 1,
          ),
        ],
      )),
    );
  }
}
