// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/shimmer.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/UI/view/old_order/last_order_details.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';

import 'package:arafat/core/theme/app_colors.dart';

class LastOrder extends StatefulWidget {
  static const route = "LastOrder";

  @override
  LastOrderState createState() => LastOrderState();
}

class LastOrderState extends State<LastOrder> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getLastOrder();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barPage(context, "الطلبات السابقه", 1),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: SingleChildScrollView(
        child: Container(
          // height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/image/Background.png"),
              fit: BoxFit.cover, // خليها cover علشان تملى الشاشة كلها
            ),
          ),
          child: Column(
            children: [
              Consumer<CatProvider>(builder: (context, provider, child) {
                if (provider.listLastOrder.hasData) {
                  if (provider.listLastOrder.data!.isNotEmpty) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height - 10,
                      child: ListView.builder(
                          padding: EdgeInsets.all(20.0),
                          itemCount: provider.listLastOrder.data!.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                                padding: EdgeInsets.all(10.0),
                                child: InkWell(
                                  onTap: () {
                                    AppNavigator.navigateTo(
                                        context, LastOrderDetail(index: index));
                                  },
                                  child: FieldBody(
                                      index: index,
                                         onPressed:  () {
                                        AppNavigator.navigateTo(
                                            context, LastLine(index: index));
                                      },
                                      value: provider
                                          .listLastOrder.data![index].name,
                                      keey: " رقم الطلب"),
                                ));
                          }),
                    );
                  } else {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                            "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                        textGlobalBlackBold25(
                            context: context, text: "ليس لديك طلبات سابقه  "),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: customElevatedButtonWithIcon(context,
                              title: "يمكنك تصفح اقسام اخري",
                              function: () async {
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
                  return SizedBox(
                    height: MediaQuery.of(context).size.height - 10,
                    child: ListView.builder(
                        padding: EdgeInsets.all(20.0),
                        itemCount: 10,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                              padding: EdgeInsets.all(10.0),
                              child:
                                  SizedBox(height: 100, child: new Skeleton()));
                        }),
                  );
                }
              }),
              //  customShowAllScreen("المنتجات الاكثر طلبا",context),
              //OfferWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class LastLine extends StatefulWidget {
  static const route = "LastLine";
  int index;
  LastLine({Key? key, required this.index}) : super(key: key);

  @override
  LastLineState createState() => LastLineState();
}

class FieldBody2 extends StatelessWidget {
  late String keey;
  late String value;

  FieldBody2({required this.value, required this.keey});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    textGlobalBlackBold16(context: context, text: keey),
                  ],
                  mainAxisAlignment: MainAxisAlignment.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: textGlobalBlackNormal16(
                            context: context, text: value)),
                    ElevatedButton(
                        onPressed: () {},
                        child: const Icon(Icons.arrow_forward_ios)),
                  ],
                ),
              ],
            )),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class LastLineState extends State<LastLine> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getOrderDetails(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barPage(context, "تفاصيل الطلب", 1),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: SingleChildScrollView(
        child: Container(
          // height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/image/Background.png"),
              fit: BoxFit.cover, // خليها cover علشان تملى الشاشة كلها
            ),
          ),
          child: Column(
            children: [
              Consumer<CatProvider>(builder: (context, provider, child) {
                if (provider.listLastOrder.hasData) {
                  if (provider.listLastOrder.data!.isNotEmpty) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height - 10,
                      child: ListView.builder(
                          padding: EdgeInsets.all(20.0),
                          itemCount: provider.lineModeList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                AppNavigator.navigateTo(
                                    context, LastOrderDetail(index: index));
                              },
                              child: Padding(
                                  padding: EdgeInsets.all(10.0),
                                  child: FieldBody2(
                                      value: provider.lineModeList![index].name,
                                      keey: " رقم الطلب")),
                            );
                          }),
                    );
                  } else {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                            "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                        textGlobalBlackBold25(
                            context: context, text: "ليس لديك طلبات سابقه  "),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: customElevatedButtonWithIcon(context,
                              title: "يمكنك تصفح اقسام اخري",
                              function: () async {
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
                  return SizedBox(
                    height: MediaQuery.of(context).size.height - 10,
                    child: ListView.builder(
                        padding: EdgeInsets.all(20.0),
                        itemCount: 10,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                              padding: EdgeInsets.all(10.0),
                              child:
                                  SizedBox(height: 100, child: new Skeleton()));
                        }),
                  );
                }
              }),
              //  customShowAllScreen("المنتجات الاكثر طلبا",context),
              //OfferWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class FieldBody extends StatelessWidget {
  late String keey;
  late String value;
  late int index;
  final void Function()? onPressed;

  FieldBody({required this.value, required this.keey, required this.index, this.onPressed});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    textGlobalBlackBold16(context: context, text: keey),
                  ],
                  mainAxisAlignment: MainAxisAlignment.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: textGlobalBlackNormal16(
                            context: context, text: value)),
                    ElevatedButton(
                        onPressed: onPressed,
                        child: const Icon(Icons.arrow_forward_ios)),
                  ],
                ),
              ],
            )),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
