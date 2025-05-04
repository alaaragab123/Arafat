import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/login.dart';
import 'package:arafat/UI/view/cart/index.dart';
import 'package:arafat/UI/view/product/product_details.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

import '../variants/index.dart';

class ProductWidget extends StatelessWidget {
  ProductVarints? cataModel;
  ProductModel? productModel;
  ProductWidget({required this.cataModel, required this.productModel});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      onTap: () {
        AppNavigator.navigateTo(
            context,
            ProductDetails(
              productModel: productModel!,
              checkId: true,
              productVarints: cataModel!,
            ));
      },
      child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: AppColor.colorLightGray),
              borderRadius: BorderRadius.circular(5)),
          child: Column(
            children: [
              cataModel!.imageDisplay == ""
                  ? Image.asset(
                      "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                      height: 70,
                    )
                  : Image.network(cataModel!.imageDisplay,
                      height: 70,
                      headers: {
                          'Authorization':
                              'Bearer 0XQaQN02Kci1Vr580j97LwGqLMu9kp',
                          'Cookie':
                              'session_id=5f66951b0e3326282569672327d6f7879c8587a7'
                        }),
              textGlobalBlackNormal16(
                  context: context, text: cataModel!.displayName),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  textGlobalBlackNormal16(
                      context: context,
                      text: cataModel!.unitOfMeasureId.toString() +
                          cataModel!.unitOfMeasure.toString()),
                  textGlobalBlackNormal16(
                      context: context, text: "= ${cataModel!.listPrice} ج"),
                ],
              ),
              /*Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: AppColor.colorLightGray)
                      ,color: AppColor.colorGray,
                      borderRadius: BorderRadius.circular(5)),child:

            //  textGlobalWhiteBold20(context:context ,text: "اضف الي سله")),*/
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: customElevatedButtonWithIcon(context,
                    title: "اضف الي سله", function: () async {
                  final validationService =
                      Provider.of<CatProvider>(context, listen: false);
                  print("//////////////////////");
                  await validationService.getProductPrice(cataModel!.id);

                  bottomSheetVaritans(
                      image: cataModel!.imageDisplay,
                      context: context,
                      cataModel: cataModel!,
                      height: 800.0);
                  /*                 if(CacheHelper.getData(key: "token")!=null) {
                     final validationService = Provider.of<CatProvider>(
                         context, listen: false);
                     validationService.addCart(Product(
                         id: cataModel!.id,
                         count: 1,
idApi: cataModel!.id,
                         name: cataModel!.displayName,
                         time: DateTime.now().toIso8601String(),
                         description: "",
                         price: cataModel!.price,
                         image: cataModel!.imageDisplay.toString()));
                     AppNavigator.navigateTo(context,CartScreen());
                 //    displaySnackBar(context, "تمت الاضافه");
                   }else{
                     AppNavigator.navigateTo(context,LoginScreen());
                   }*/
                },
                    height: 35,
                    color: AppColor.fillColor,
                    backGroundColor: AppColor.liteBlack),
              )
            ],
          )),
    );
  }
}
