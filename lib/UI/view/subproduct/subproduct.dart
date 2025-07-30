// ignore_for_file: unused_local_variable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable

import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/shimmer.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/variants/index.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/helper/costant/constant.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../core/model/product_local_lite.dart';
import '../cart/index.dart';
import '../product/product_details.dart';

class SubSubdepartment extends StatefulWidget {
  static const route = "SubSubdepartment";
  String id;
  String name;
  int sortProduct;
  String mcateg;
  SubSubdepartment(
      {required this.sortProduct, required this.id, required this.name,required this.mcateg});
  @override
  SubSubdepartmentState createState() => SubSubdepartmentState();
}

class SubSubdepartmentState extends State<SubSubdepartment> {
  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    final userData = Provider.of<UserProvider>(context, listen: false);

    validationService.listCompanyState.data = [];

    validationService.listCompanyState = ProviderGeneralState(waiting: true);
    print("id=====${widget.id}");

    if (widget.sortProduct != 2) {
      await validationService.getCompany(widget.id);
    }
    validationService.getCart();

    switch (widget.sortProduct) {
      case 1:
        validationService.getProductsByName(widget.name, widget.mcateg);
        break;
      case 0:
        validationService.getProductsByName(widget.name, widget.mcateg);
        break;
      case 2:
        validationService.getProductPromo();
        break;
    }
    print("name://// ${widget.name}");
    print("namecateg:/// ${widget.mcateg}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barPage(context, widget.name, 1),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/image/Background.png"),
                fit: BoxFit.cover, // خليها cover علشان تملى الشاشة كلها
              ),
            ),
          ),
          SingleChildScrollView(
            child: Container(
              alignment: Alignment.topRight,
              child: Column(children: [
                Consumer<CatProvider>(builder: (context, provider, child) {
                  if (provider.listCompanyState.hasData) {
                    if (provider.listCompanyState.data!.isNotEmpty) {
                      return Row(children: [
                        textGlobalBlackBold16(context: context, text: "الشركات")
                      ]);
                    } else {
                      return const SizedBox(height: 0);
                    }
                  } else {
                    return const SizedBox(height: 0);
                  }
                }),
                Consumer<CatProvider>(builder: (context, provider, child) {
                  if (provider.listCompanyState.hasData) {
                    if (provider.listCompanyState.data!.isNotEmpty) {
                      return SizedBox(
                          height: 120,
                          child: SubView(
                            name: widget.name,
                          ));
                    } else {
                      return const SizedBox(height: 0);
                    }
                  } else {
                    return const SizedBox(height: 0);
                  }
                }),
                Consumer<CatProvider>(builder: (context, provider, child) {
                  if (provider.listCompanyState.hasData) {
                    if (provider.listCompanyState.data!.isNotEmpty) {
                      return Column(
                        children: const [
                          SizedBox(
                            height: 20,
                          ),
                          Divider(
                            color: Colors.grey,
                            thickness: 1,
                          )
                        ],
                      );
                    } else {
                      return const SizedBox(height: 0);
                    }
                  } else {
                    return const SizedBox(height: 0);
                  }
                }),

                ///////////////////////--------/////////////////////////////////
                Consumer<CatProvider>(builder: (context, provider, child) {
                  if (provider.listproductState.hasData) {
                    if (provider.listproductState.data!.isNotEmpty) {
                      return Container(
                        child: GridView.builder(
                          primary: true,
                          shrinkWrap: true,
                          addAutomaticKeepAlives: true,
                          scrollDirection: Axis.vertical,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.listproductState.data!.length,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2),
                          itemBuilder: (BuildContext context, int index) {
                            return Row(children: [
                              GestureDetector(
                                  onTap: () {},
                                  child: ProductWidget(
                                      cataModel:
                                      provider.listproductState.data![index],
                                      index: index)),
                              const SizedBox(height: 50)
                            ]);
                          },
                        ),
                      );
                    } else {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                              "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                          textGlobalBlackBold25(
                              context: context, text: "لم تتوفر منتجات"),
                        ],
                      );
                    }
                  } else {
                    return Center(
                        child: Padding(
                            padding: const EdgeInsets.only(top: 40,bottom: 20,left: 0,right: 0),
                            child: Skeleton2(
                              height: 600,
                              width: MediaQuery.of(context).size.width,
                              widthImage: MediaQuery.of(context).size.width,
                              heightImage: 400,
                            )));
                  }
                }),
                const SizedBox(
                  height: 85,
                )
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<CatProvider>(
        builder: (context, provider, child) {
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
                        AppNavigator.navigateTo(context, CartScreen());
                      },
                      child: textGlobalWhiteBold16(
                          context: context, text: " شوف السلة")),
                  textGlobalWhiteBold16(
                      context: context, text: provider.finalPrice.toString()),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductWidget extends StatefulWidget {
  ProductModel? cataModel;
  int index;
  ProductWidget({required this.cataModel, required this.index});

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  int productCount = 0;

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
    updateProductCount();
  }

  void updateProductCount() async {
    // see if this product in the cart
    await context
        .read<CatProvider>()
        .getProductByIdCart(widget.cataModel!.id)
        .then((product) {
      setState(
        () {
          product != null ? productCount = product.count : productCount = 0;
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.cataModel!.id.toString()),
      onVisibilityChanged: (info) {
        if (info.visibleFraction >= 0.5) {
          updateProductCount();
        }
      },
      child: GestureDetector(
        onTap: () {
          var variant = widget.cataModel!.productVariants[0];

          double qtyAvailable = double.tryParse(variant['qty_available'].toString()) ?? 0;
          double limitOnHandQuantity = double.tryParse(variant['limit on hand quantity'].toString()) ?? 0;

          int nextCount = productCount + 1;
          double remaining = qtyAvailable - nextCount;

          if (limitOnHandQuantity != 0 && remaining < limitOnHandQuantity) {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.warning,
              animType: AnimType.rightSlide,
              title: 'الكمية غير متاحة',
              desc: 'لا يمكن إضافة الكمية المطلوبة لأن المخزون المتبقي أقل من الحد الأدنى.',
              btnOkOnPress: () {},
            ).show();
            return;
          }
          if ((widget.cataModel!.variantsCount != 1 ||
                  widget.cataModel!.unitsMulti == true) ||
              (widget.cataModel!.variantsCount != 1 &&
                  widget.cataModel!.unitsMulti == true) ||
              (widget.cataModel!.variantsCount == 1 &&
                  widget.cataModel!.unitsMulti == true)) {
            final validationService =
                Provider.of<CatProvider>(context, listen: false);
            validationService.getProductPrice(widget.cataModel!.id);
            validationService.getVariants(widget.index);
            validationService.getCart();

            AppNavigator.navigateTo(
                context,
                VariantisIndex(
                  name: widget.cataModel!.displayName,
                  index: widget.index,
                  productModel: widget.cataModel!,
                ));
          } else {
            AppNavigator.navigateTo(
                context,
                ProductDetails(
                  productModel: widget.cataModel!,
                  checkId: true,
                  productVarints: ProductVarints(
                      price: 12,
                      listPrice: 12,
                      displayName: "",
                      imageDisplay: "",
                      unitOfMeasure: '',
                      qtyAvailable: 0.0,
                      limitOnHandQuantity: 0.0,
                      des: '',
                      id: 12,
                      unitOfMeasureId: 12),
                ));
          }
        },
        child: Container(
            width:
                MediaQuery.of(context).size.width * 0.45, // 45% من عرض الشاشة
            decoration: BoxDecoration(
                border: Border.all(color: AppColor.colorLightGray),
                borderRadius: BorderRadius.circular(5)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                widget.cataModel!.imageDisplay == ""
                    ? Image.asset(
                        "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                        height: 45,
                      )
                    : Image.network(
                        widget.cataModel!.imageDisplay.toString(),
                        height: 70,
                        width: MediaQuery.of(context).size.width *
                            0.45, // 45% من عرض الشاشة
                        // fit: BoxFit.cover, // أو BoxFit.contain حسب الحاجة
                        headers: const {
                          'Authorization':
                              'Bearer 0XQaQN02Kci1Vr580j97LwGqLMu9kp',
                          'Cookie':
                              'session_id=7e1af76c0b4dca004ed7e331665d1eff66e944f4'
                        },
                      ),
                const SizedBox(
                  height: 10,
                ),
                textGlobalBlackBold13(
                    context: context, text: widget.cataModel!.displayName),
                widget.cataModel!.variantsCount == 1 &&
                        widget.cataModel!.unitsMulti != true
                    ? Consumer<CatProvider>(
                        builder: (context, provider, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                                radius: 15,
                                backgroundColor: AppColor.greenColor,
                                child: IconButton(
                                    onPressed: () async {
                                      var variant = widget.cataModel!.productVariants[0];

                                      double qtyAvailable = double.tryParse(variant['qty_available'].toString()) ?? 0;
                                      double limitOnHandQuantity = double.tryParse(variant['limit on hand quantity'].toString()) ?? 0;

                                      int nextCount = productCount + 1;
                                      double remaining = qtyAvailable - nextCount;

                                      if (limitOnHandQuantity != 0 && remaining < limitOnHandQuantity) {
                                        AwesomeDialog(
                                          context: context,
                                          dialogType: DialogType.warning,
                                          animType: AnimType.rightSlide,
                                          title: 'الكمية غير متاحة',
                                          desc: 'لا يمكن إضافة الكمية المطلوبة لأن المخزون المتبقي أقل من الحد الأدنى.',
                                          btnOkOnPress: () {},
                                        ).show();
                                        return;
                                      }

                                      // لو الشرط فوق معداش بيكمل الكود هنا
                                      provider.addCounter(widget.index, 0);
                                      productCount++;
                                      var product = await provider.getProductByIdCart(widget.cataModel!.id);

                                      if (product == null) {
                                        provider.addCart(Product(
                                          id: widget.cataModel!.id,
                                          quantity: widget.cataModel!.unitOfMeasure,
                                          count: productCount,
                                          idApi: widget.cataModel!.id,
                                          unit: widget.cataModel!.unitOfMeasureId,
                                          name: widget.cataModel!.displayName,
                                          idProduct: widget.cataModel!.id,
                                          listPrice: widget.cataModel!.listPrice,
                                          time: DateTime.now().toIso8601String(),
                                          description: widget.cataModel!.unitOfMeasure,
                                          price: widget.cataModel!.price,
                                          image: provider.listproductState.data![widget.index].imageDisplay,
                                        ));
                                        provider.addPrice(widget.cataModel!.price);
                                        provider.lengthCart(true);
                                      } else {
                                        provider.updateCart(Product(
                                          id: widget.cataModel!.id,
                                          quantity: widget.cataModel!.unitOfMeasure,
                                          listPrice: widget.cataModel!.listPrice,
                                          count: productCount,
                                          idProduct: widget.cataModel!.id,
                                          idApi: widget.cataModel!.id,
                                          unit: widget.cataModel!.unitOfMeasureId,
                                          name: widget.cataModel!.displayName,
                                          time: DateTime.now().toIso8601String(),
                                          description: "",
                                          price: widget.cataModel!.price,
                                          image: provider.listproductState.data![widget.index].imageDisplay,
                                        ));
                                        provider.addPrice(widget.cataModel!.price);
                                        provider.getCart();
                                      }

                                      print("${widget.cataModel!.productVariants[0]['limit on hand quantity']} ططططط م ");
                                    },

                                  iconSize: 10,
                                  icon: Icon(Icons.add),
                                  color: Colors.white,
                                )),
                            textGlobalBlackNormal16(
                                context: context,
                                text: productCount.toString()),
                            CircleAvatar(
                                radius: 15,
                                backgroundColor: AppColor.redColor,
                                child: IconButton(
                                  onPressed: () async {
                                    if (productCount != 0) {
                                      provider
                                          .minsPrice(widget.cataModel!.price);
                                    }
                                    if (provider.finalPrice < 0) {
                                      provider.finalPrice = 0;
                                    }

                                    var product =
                                        await provider.getProductByIdCart(
                                            widget.cataModel!.id);
                                    provider.minCounter(widget.index, 0);
                                    if (productCount > 0) {
                                      productCount--;
                                    }

                                    if (product != null) {
                                      if (productCount > 0) {
                                        provider.updateCart(Product(
                                            id: widget.cataModel!.id,
                                            idProduct: widget.cataModel!.id,
                                            unit: widget
                                                .cataModel!.unitOfMeasureId,
                                            quantity:
                                                widget.cataModel!.unitOfMeasure,
                                            listPrice:
                                                widget.cataModel!.listPrice,
                                            count: productCount,
                                            idApi: widget.cataModel!.id,
                                            name: widget.cataModel!.displayName,
                                            time: DateTime.now()
                                                .toIso8601String(),
                                            description: "",
                                            price: widget.cataModel!.price,
                                            image: widget
                                                .cataModel!.imageDisplay
                                                .toString()));
                                      } else {
                                        await provider
                                            .deleteCart(widget.cataModel!.id);

                                        provider.lengthCart(false);
                                      }
                                    }
                                  },
                                  iconSize: 10,
                                  icon: Icon(Icons.minimize),
                                  color: Colors.white,
                                ))
                          ],
                        );
                      })
                    : textGlobalBlackNormal16(
                        context: context, text: "اختر الوحده"),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      textGlobalBlackBold16(
                          context: context,
                          text: widget.cataModel!.unitOfMeasure.toString()),
                      widget.cataModel!.price != widget.cataModel!.listPrice
                          ? Wrap(spacing: -15, children: [
                              textGlobalBlackBold16Line(
                                  context: context,
                                  text:
                                      "${widget.cataModel!.price.toString()} ج"),
                              textGlobalBlackBold16(
                                  context: context,
                                  text:
                                      "= ${widget.cataModel!.listPrice.toString()} ج")
                            ])
                          : textGlobalBlackBold20(
                              context: context,
                              text:
                                  "= ${widget.cataModel!.price.toString()} ج"),
                    ],
                  ),
                ),
              ],
            )),
      ),
    );
  }
}

class Sub extends StatelessWidget {
  String name;
  Sub({required this.name});
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    return GestureDetector(
      onTap: () {
        validationService.listproductState =
            ProviderGeneralState(waiting: true);
        validationService.notifyListeners();
        validationService.getProductsByName(name, '');
      },
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.all(3),
          child: Container(
            decoration: BoxDecoration(
                color: AppColor.colorLightGray,
                borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Padding(
                    padding:
                        addSymmetricPaddingSpace(horizontal: 10, vertical: 10),
                    child: Image.asset(
                      "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                      width: 70,
                      height: 45,
                      fit: BoxFit.contain,
                    )),
                textGlobalBlackBold16(context: context, text: "كل الشركات"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SubView extends StatelessWidget {
  String name;
  SubView({required this.name});
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        children: [
          Sub(name: name),
          for (int i = 0;
              i < validationService.listCompanyState.data!.length;
              i++)
            GestureDetector(
              onTap: () {
                validationService.listproductState =
                    ProviderGeneralState(waiting: true);
                validationService.notifyListeners();
                validationService.getProductsByName(
                    validationService.listCompanyState.data![i].displayName
                        .trim(),
                    name.trim());
              },
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Container(
                    decoration: BoxDecoration(
                        color: AppColor.colorLightGray,
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        Padding(
                          padding: addSymmetricPaddingSpace(
                              horizontal: 10, vertical: 10),
                          child: validationService
                                      .listCompanyState.data![i].imageDisply ==
                                  ""
                              ? Image.asset(
                                  "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                                  width: 70,
                                  height: 40,
                                  fit: BoxFit.contain,
                                )
                              : Image.memory(
                                  validationService
                                      .listCompanyState.data![i].imageDisply,
                                  width: 70,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        textGlobalBlackBold18(
                            context: context,
                            text: validationService
                                .listCompanyState.data![i].displayName),
                      ],
                    ),
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }
}
