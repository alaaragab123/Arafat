import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/cart/index.dart';
import 'package:arafat/UI/view/search/search_screen.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

appBarHome(BuildContext context, title) {
  return AppBar(
    leading: const Icon(
      Icons.menu,
      color: AppColor.liteBlack,
    ),
    centerTitle: true,
    backgroundColor: AppColor.fillColor,
    title: textGlobalBlackBold16(context: context, text: title),
    actions: [
      GestureDetector(
        onTap: () {
          print("////////////////");
          AppNavigator.navigateTo(context, SearchScreen());
        },
        child: const Padding(
            padding: EdgeInsets.all(10.0),
            child: Icon(
              Icons.search,
              color: AppColor.liteBlack,
            )),
      )
    ],
  );
}

barPage(BuildContext context, title, index) {
  return AppBar(
    leading: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: const Icon(
          Icons.arrow_back,
          color: AppColor.liteBlack,
        )),
    centerTitle: true,
    backgroundColor: AppColor.fillColor,
    title: textGlobalBlackBold16(context: context, text: title),
    actions: [
      GestureDetector(
          onTap: () {
            AppNavigator.navigateTo(context, CartScreen());
          },
          child: index != 0
              ? Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.card_travel,
                    color: AppColor.liteBlack,
                  ))
              : SizedBox()),
    ],
  );
}
