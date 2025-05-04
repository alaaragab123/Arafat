import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/sign_up.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';

import 'custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  static const route = "LoginScreen";
  final TextEditingController controllerMobile = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  //final TextEditingController  controller
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: barPage(context, "تسجيل الدخول", 0),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
                    "assets/image/—Pngtree—vector supermarket shopping cart_1460253.png"),
                fit: BoxFit.cover)),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: textField(
                  controller: controllerMobile,
                  icon: Icons.mobile_screen_share,
                  hintText: "الموبايل"),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
                padding: const EdgeInsets.all(10),
                child: textField(
                  controller: controllerPassword,
                  hintText: "كلمه السر",
                  icon: Icons.password,
                )),
//Expanded(child: Container(color: Colors.white,)),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: customElevatedButtonWithIcon(context,
                  title: "تسجيل الدخول", function: () async {
                final validationService =
                    Provider.of<UserProvider>(context, listen: false);
                var response = await validationService.loginCustomer(
                    mobile: controllerMobile.text,
                    password: controllerPassword.text);
                switch (response) {
                  case 100:
                    displaySnackBar(context, "يرجي مراجعه الموبايل ");
                    break;
                  case 200:
                    //    displaySnackBar(context, "تم تسجيل   ");
                    validationService.listen();
                    AppNavigator.navigateTo(context, HomeScreen());
                    break;
                }

                return response;
              },
                  height: 45,
                  color: AppColor.fillColor,
                  backGroundColor: AppColor.liteBlack),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: customElevatedButtonWithIcon(context, title: "انشاء حساب",
                  function: () {
                AppNavigator.navigateTo(context, SignUpScreen());
              },
                  height: 45,
                  color: AppColor.fillColor,
                  backGroundColor: Colors.black),
            ),
            // customShowAllScreen("الاقتراحات"),
            // SuggestWidget()
          ],
        ),
      ),
    );
  }
}
