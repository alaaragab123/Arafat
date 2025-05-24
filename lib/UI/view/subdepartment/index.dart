// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_constructors, must_be_immutable, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/shimmer.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/home/home.dart';

import 'package:arafat/UI/view/subdepartment/widget/subdepartmentview.dart';

import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';

import 'package:arafat/core/theme/app_colors.dart';

class SubScreen extends StatefulWidget {
  static const route = "SubScreen";
  String id;
  String name;
  SubScreen({required this.id, required this.name});
  @override
  SubScreenState createState() => SubScreenState();
}

class SubScreenState extends State<SubScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getSub(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barPage(context, widget.name , 1),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: SingleChildScrollView(
        child: Container(
          // height: MediaQuery.of(context).size.height,
          color: Colors.white,
          child: Column(
            children: [
              Row(children: [
                textGlobalBlackBold16(context: context, text: widget.name),
              ]),
              Consumer<CatProvider>(builder: (context, provider, child) {
                if (provider.listSubGeneralState.hasData) {
                  if (provider.listSubGeneralState.data!.isNotEmpty) {
                    return SubView(mcateg: widget.name,);
                  } else {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                            "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                        textGlobalBlackBold25(
                            context: context, text: "لم تتوفر اقسام  "),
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
                    height: MediaQuery.of(context).size.height - 200,
                    child: GridView.builder(
                      primary: true,
                      shrinkWrap: true,
                      addAutomaticKeepAlives: true,
                      scrollDirection: Axis.vertical,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3),
                      itemBuilder: (context, index) => const NewsCardSkelton(),
                    ),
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

customShowAllScreen(title, context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
    child: Row(
      children: [
        const Icon(
          Icons.apartment_sharp,
          color: AppColor.liteBlack,
        ),
        textGlobalBlackBold16(context: context, text: title)
      ],
    ),
  );
}
