import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/reusaple_componant/show_login_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

import 'details_order.dart';

class CartScreen extends StatefulWidget {
  static const route = "CartScreen";
  @override
  CartScreenState createState() => CartScreenState();
}

class CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getCart();
    final validationService2 =
        Provider.of<UserProvider>(context, listen: false);
    await validationService2.getUserprofile();
  }

  @override
  Widget build(BuildContext context) {
    return BodyCart();
  }
}

class BodyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    // TODO: implement build
    return Scaffold(
        appBar: barPage(context, "عربيتي", 0),
        // padding: EdgeInsets.zero,
        // showAppBar: false,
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
            Consumer<CatProvider>(builder: (context, provider, child) {
              if (provider.listCartState.hasData) {
                if (provider.listCartState.data!.isNotEmpty) {
                  return ListCart();
                } else {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                          "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                      textGlobalBlackBold25(
                          context: context, text: "لا يوجد  لديك منتجات "),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: customElevatedButtonWithIcon(context,
                            title: "املا عربيتك", function: () async {
                              AppNavigator.navigateTo(context, HomeScreen());
                            },
                            height: 45,
                            color: AppColor.white,
                            backGroundColor: AppColor.liteBlack),
                      )
                    ],
                  );
                }
              } else {
                return Progress();
              }
            })
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton:
            Consumer<CatProvider>(builder: (context, provider, child) {
          if (provider.listCartState.hasData) {
            if (provider.listCartState.data!.length != 0) {
              return Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: customElevatedButtonWithIcon(context,
                    title: "تاكيد الطلب", function: () async {
                  provider.price();
                  //todo check if he is loggedin first
                  CacheHelper.getData(key: "token") != null
                      ? AppNavigator.navigateTo(context, DetailsOrder())
                      : showLoginDialog(context);
                },
                    height: 45,
                    color: AppColor.white,
                    backGroundColor: AppColor.liteBlack),
              );
            } else {
              return SizedBox(
                height: 0,
              );
            }
          } else {
            return SizedBox(
              height: 0,
            );
          }
        }));
  }
}

class ListCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final validationService = Provider.of<CatProvider>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.only(bottom: 70),
      child: ListView.builder(
          itemCount: validationService.listCartState.data!.length,
          itemBuilder: (BuildContext context, int index) {
            return CartItem(
              product: validationService.listCartState.data![index],
              index: index,
            );
          }),
    );
  }
}

class CartItem extends StatelessWidget {
  Product product;
  int index;

  CartItem({required this.product, required this.index});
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
              Image.network(product.image,
                  width: 140,
                  height: 90,
                  headers: const {
                    'Authorization': 'Bearer 0XQaQN02Kci1Vr580j97LwGqLMu9kp',
                    'Cookie':
                        'session_id=7e1af76c0b4dca004ed7e331665d1eff66e944f4'
                  }),

              //  Image.asset("assets/image/5a34f90ce4d7a7.2345556715134210689373.png",width: 140,height: 90,),
              Column(
                children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width - 240,
                      child: textGlobalBlackBold16(
                          context: context, text: product.name)),

                  // textGlobalBlackBold16(
                  //     context: context, text: "${product.price.toString()}ج "),
                  product.price != product.listPrice
                      ? Wrap(spacing: -15, children: [
                          textGlobalBlackBold16Line(
                              context: context,
                              text: "${product.price.toString()} ج"),
                          textGlobalBlackBold16(
                              context: context,
                              text: "= ${product.listPrice.toString()} ج")
                        ])
                      : textGlobalBlackBold20(
                          context: context,
                          text: "= ${product.price.toString()} ج"),
                  textGlobalBlackBold16(
                      context: context,
                      text:
                          "${product.count.toString()}${product.quantity.toString()}"),
                  //  textGlobalBlackBold16(context: context,text: "${product.description.toString()}قطعه "),
                ],
              ),

              CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColor.liteBlack,
                  child: IconButton(
                    onPressed: () async {
                      await validationService.deleteCart(product.idProduct);
                      validationService.getCart();
                    },
                    iconSize: 20,
                    icon: Icon(Icons.delete),
                    color: Colors.white,
                  ))
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: customElevatedButtonWithIcon(context, title: "+",
                function: () {
              validationService.listCartState.data![index].count =
                  validationService.listCartState.data![index].count + 1;
              validationService
                  .updateCart(validationService.listCartState.data![index]);
              // validationService.getCart();

              // AppNavigator.navigateTo(context, SignUpScreen());
            },
                height: 45,
                color: AppColor.fillColor,
                backGroundColor: Colors.green),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: customElevatedButtonWithIcon(context, title: "-",
                function: () {
              if (product.count > 1) {
                product.count = product.count - 1;
                final validationService =
                    Provider.of<CatProvider>(context, listen: false);
                validationService.updateCart(product);
                validationService.getCart();
              }

              // AppNavigator.navigateTo(context, SignUpScreen());
            },
                height: 45,
                color: AppColor.fillColor,
                backGroundColor: Colors.red),
          ),
        ],
      )),
    );
  }
}
