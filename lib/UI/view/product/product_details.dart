import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/login.dart';
import 'package:arafat/UI/view/cart/index.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/UI/view/home/offrer_widget.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/product_model.dart';
import 'package:arafat/core/model/product_varients_model.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

import '../../variants/index.dart';

class ProductDetails extends StatefulWidget {
  ProductModel productModel;
  ProductVarints productVarints;
  bool checkId;
  ProductDetails(
      {Key? key,
      required this.productModel,
      required this.productVarints,
      required this.checkId})
      : super(key: key);
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return ProductDetailsState();
  }
}

class ProductDetailsState extends State<ProductDetails> {
  static const route = "ProductDetails";

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    intit();
  }

  intit() async {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    await validationService.getProductPrice(widget.productModel.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barPage(context, widget.productModel.displayName, 1),
      backgroundColor: Colors.white,
      // padding: EdgeInsets.zero,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          widget.productModel.imageDisplay == ""
              ? Image.asset(
                  "assets/image/—Pngtree—daily shopping cart_5398373.png",
                  height: 350,
                )
              : Image.network(
                  widget.productModel.imageDisplay,
                  height: 350,
                ),

          Expanded(
            child: Container(

                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/image/Background.png"),
                    fit: BoxFit.cover, // خليها cover علشان تملى الشاشة كلها
                  ),

                  ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: textGlobalBlackBold25(
                              context: context,
                              text: "${widget.productModel.displayName}"),
                        )
                      ],
                    ),

                    /*     Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                            const SizedBox(width: 10,),
                            Expanded(child:
                            textGlobalBlackNormal6Line(context:context,text:"${widget.productModel.des}"
                            ),
                            )],),*/

                    SizedBox(
                      height: 10,
                    ),

/*    Consumer<CatProvider>(
    builder: (context, provider, child) {
    if (provider.listProductPrice.hasData) {
    if(provider.listProductPrice.data!.isNotEmpty) {
    return SizedBox(height: 100,child: SubView2());

    }else{
      return Progress();
    }
    }else{
      return Progress();
    }}),*/

                    widget.productModel.price != widget.productModel.listPrice
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
                              textGlobalBlackNormal6Line(
                                  context: context,
                                  text: "السعر قبل الخصم :"
                                      "${widget.productModel.price.toString()} "),
                            ],
                          )
                        : const SizedBox(
                            height: 0,
                          ),
                    SizedBox(
                      height: 10,
                    ),

                    widget.productModel.price != widget.productModel.listPrice
                        ? field(
                            title: "السعر بعد الخصم :",
                            value:
                                "${widget.productModel.listPrice.toString()} ج ")
                        : field(
                            title: "السعر :",
                            value:
                                "${widget.productModel.price.toString()} ج "),
                    SizedBox(
                      height: 10,
                    ),

                    //
                    // field(title:" الكميه المتوفره :" , value: "${widget.productModel.qtyAvailable.toString()}   ${widget.productModel.unitOfMeasure}")
                    SizedBox(
                      height: 10,
                    ),

                    //  customShowAllScreen("المنتجات الاكثر طلبا",context),
                    //OfferWidget(),   const  SizedBox(height: 50,),

                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: customElevatedButtonWithIcon(context,
                          title: "اضف الي سله", function: () async {
                        if (widget.checkId == true) {
                          if (CacheHelper.getData(key: "token") != null) {
                            final validationService = Provider.of<CatProvider>(
                                context,
                                listen: false);
                            await validationService.addCart(Product(
                                id: widget.productModel.id,
                                count: 1,
                                idProduct: widget.productModel.id,
                                quantity: widget.productModel.unitOfMeasure,
                                unit: widget.productModel.unitOfMeasureId,
                                listPrice: widget.productModel.listPrice,
                                idApi: widget.productModel.id,
                                name: widget.productModel.displayName,
                                time: DateTime.now().toIso8601String(),
                                description: "",
                                price: widget.productModel.price,
                                image: widget.productModel.imageDisplay
                                    .toString()));
                            AppNavigator.navigateTo(context, CartScreen());
                            //   displaySnackBar(context, "تمت الاضافه");
                          } else {
                            AppNavigator.navigateTo(context, LoginScreen());
                          }
                        } else {
                          final validationService =
                              Provider.of<CatProvider>(context, listen: false);
                          print("//////////////////////");
                          await validationService
                              .getProductPrice(widget.productModel!.id);

                          bottomSheetVaritans(
                              context: context,
                              cataModel: widget.productVarints,
                              image: widget.productModel.imageDisplay,
                              height: 800.0);
                        }
                      },
                          height: 45,
                          color: AppColor.fillColor,
                          backGroundColor: AppColor.liteBlack),
                    ),
//Expanded(child: Container()),
                    const SizedBox(
                      height: 100,
                    )
                  ],
                ),
              ),
            ),
          ),

          //Image.asset("assets/image/jk.png",height: 200,),
        ],
      ),
    );
  }
}

class field extends StatelessWidget {
  String title;
  String value;
  field({required this.title, required this.value});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),
        textGlobalBlackBold16(context: context, text: title),
        textGlobalGreyBold15(context: context, text: value)
      ],
    );
  }
}

class SubView2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    // TODO: implement build
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView.builder(
          reverse: true,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: validationService.listProductPrice.data!.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {},
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Padding(
                  padding: EdgeInsets.all(3),
                  child: Container(
                    // alignment: Alignment.bottomLeft,
                    decoration: BoxDecoration(
                        color: AppColor
                            .colorLightGray, //new Color.fromRGBO(255, 0, 0, 0.0),
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20.0),
                            bottomLeft: Radius.circular(20.0),
                            bottomRight: Radius.circular(20.0),
                            topRight: Radius.circular(20.0))),
                    child: Column(
                      children: [
                        textGlobalBlackBold16(
                            context: context,
                            text: validationService
                                .listProductPrice.data![index].unit),
                        textGlobalBlackBold16(
                            context: context,
                            text: validationService
                                .listProductPrice.data![index].price),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
