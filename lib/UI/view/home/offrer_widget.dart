import 'package:flutter/material.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/product/product_details.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/core/theme/custom_text_style.dart';
import 'package:arafat/helper/costant/constant.dart';

class OfferWidget extends StatelessWidget {
  OfferWidget({Key? key}) : super(key: key);
  final List<Map> offer = [
    {"title": "شبيسي", "price": "40", "newPrice": "20"},
    {"title": "شبيسي", "price": "40", "newPrice": "20"},
    {"title": "شبيسي", "price": "40", "newPrice": "20"},
    {"title": "شبيسي", "price": "40", "newPrice": "20"},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
          children: offer
              .map((e) => InkWell(
                    onTap: () {},
                    child: Padding(
                      padding:
                          addSymmetricPaddingSpace(vertical: 10, horizontal: 8),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColor.colorLightGray),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5)),
                        width: 150,
                        child: Column(
                          children: [
                            ClipRRect(
                                borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    topLeft: Radius.circular(10)),
                                child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    Image.asset(
                                      "assets/image/jk.png",
                                    ),
                                  ],
                                )),
                            textGlobalBlackNormal16(
                                context: context, text: e["title"]),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                textGlobalBlackNormal16(
                                    context: context,
                                    text: "${e["newPrice"]} ج"),
                                textGlobalBlackNormal16(
                                    context: context, text: "${e["price"]} ج"),
                              ],
                            ),
                            customElevatedButtonWithIcon(context,
                                title: "اضف الي سله",
                                function: () {},
                                height: 35,
                                color: AppColor.fillColor,
                                backGroundColor: AppColor.colorGray),
                          ],
                        ),
                      ),
                    ),
                  ))
              .toList()),
    );
  }
}
