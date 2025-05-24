import 'package:animated_text_kit/animated_text_kit.dart';

import 'package:flutter/cupertino.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/custom_text_field.dart';
import 'package:arafat/UI/view/auth/sign_up.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

class SearchScreen extends StatelessWidget {
  static const route = "SearchScreen";
  final TextEditingController controllerSearch = TextEditingController();
  SearchScreen({Key? key}) : super(key: key);
  //final TextEditingController  controller
  static const colorizeColors = [
    Colors.black,
    Colors.blue,
    Colors.yellow,
    Colors.red,
  ];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final validationService = Provider.of<CatProvider>(context, listen: false);
    return SafeArea(
      child: Scaffold(
        //  appBar:barPage(context, "ابحث هن ما تريد",0),
        // padding: EdgeInsets.zero,
        // showAppBar: false,
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 25,
                      ))
                ],
              ),

              SizedBox(
                height: 20,
              ),

              AnimatedTextKit(
                animatedTexts: [
                  ColorizeAnimatedText(
                    'ابحث عن ما تريد',
                    textStyle: GoogleFonts.tajawal(
                      color: AppColor.liteBlack,
                      decoration: TextDecoration.lineThrough,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                    colors: colorizeColors,
                  ),
                ],
                totalRepeatCount: 4,
                pause: const Duration(milliseconds: 1000),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
              //    Padding(padding:const EdgeInsets.all(20),child: TextFieldGlobal(type: 1,controller: controllerSearch,hint: "ادخل ما تريد",widthBorder: 1, label:Colors.lightBlue.shade500,icon: Icons.search,)),
              SizedBox(
                height: 10,
              ),
              textField(
                  hintText: "ابحث عن ما تريد", controller: controllerSearch),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: customElevatedButtonWithIcon(context, title: "بحث",
                    function: () async {
                  validationService.listproductState =
                      ProviderGeneralState(waiting: true);
                  AppNavigator.navigateTo(
                      context,
                      SubSubdepartment(
                        id: "12",
                        name: controllerSearch.text,
                        sortProduct: 1,
                        mcateg: '',
                      ));
                },
                    height: 45,
                    color: AppColor.fillColor,
                    backGroundColor: AppColor.liteBlack),
              ),

              Expanded(
                  child: Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                              fit: BoxFit.cover))))
            ],
          ),
        ),
      ),
    );
  }
}
