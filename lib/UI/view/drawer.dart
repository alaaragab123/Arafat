// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/login.dart';
import 'package:arafat/UI/view/auth/profile.dart';
import 'package:arafat/UI/view/company_info/index.dart';
import 'package:arafat/UI/view/old_order/index.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/provider/company_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'cart/index.dart';

class NavigationDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, provider, child) {
        return Drawer(
          child: Container(
            color: AppColor.liteBlack,
            child: Column(
              children: <Widget>[
                const SizedBox(
                  height: 50,
                ),

                createDrawerHeader(context),
                Divider(
                  color: AppColor.white,
                  thickness: 1,
                ),
                // createImageItem(context: context, onTap:(){}),
                const Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Divider(
                      thickness: 2,
                      color: AppColor.liteBlack,
                    )),
                CacheHelper.getData(key: "token") != null
                    ? createDrawerBodyItem(
                        context: context,
                        icon: Icons.card_travel,
                        text: 'عربيتي',
                        onTap: () {
                          AppNavigator.navigateTo(context, CartScreen());
                        })
                    : const SizedBox(
                        width: 0,
                      ),

                createDrawerBodyItem(
                    context: context,
                    icon: Icons.bookmark_border,
                    text: ' الطلبات السابقه',
                    onTap: () {
                      AppNavigator.navigateTo(context, LastOrder());
                    }),

                createDrawerBodyItem(
                    context: context,
                    icon: Icons.person,
                    text: 'من نحن',
                    onTap: () {
                      AppNavigator.navigateTo(context, Company());
                    }),

                Consumer<CompanyProvider>(builder: (context, provider, child) {
                  if (provider.companyGeneralState.hasData) {
                    return createDrawerBodyItem(
                        context: context,
                        icon: Icons.phone,
                        text: 'تواصل معنا',
                        onTap: () {
                          const String _url = 'https://flutter.dev';
                          print("Ggggggggggggg");

                          launch(
                              'tel: ${provider.companyGeneralState.data!.phone}');
                          //    AppNavigator.navigateTo(context, Profile ());
                        });
                  } else {
                    return SizedBox.shrink();
                  }
                }),
              CacheHelper.getData(key: "token") != null
              ? InkWell(
                onTap: () {
                  CacheHelper.removeData(key: "token");
                  provider.listen();
                },
                child: Container(
                  height: 70,
                  width: double.infinity,
                  padding: EdgeInsets.only(right: 8),

                  child: const Row(
                    children: [
                      Row(
                        children: [
                          Padding(padding: EdgeInsets.only(right: 16)),
                          Icon(
                            Icons.person_remove_alt_1_rounded,
                            color: Colors.black,
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: Text(
                              " حذف الحساب",
                              style: TextStyle(
                                  fontSize: 19,

                                  color: Colors.white,fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 5,
                      )
                    ],
                  ),
                ),
              )
              : const SizedBox(
            width: 0,
          ),
                CacheHelper.getData(key: "token") != null
                    ? createDrawerBodyItem(
                        context: context,
                        icon: Icons.exit_to_app,
                        text: 'تسجيل الخروج',
                        onTap: () async{
                          CacheHelper.removeData(key: "token");
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.remove('user_id');

                          provider.listen();
                          //    AppNavigator.navigateTo(context, Profile ());
                        })
                    : SizedBox(
                        width: 0,
                      ),

                Image.asset(
                  "assets/image/—Pngtree—shopping cart mobile shopping_5407927.png",
                  height: 180,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget createDrawerBodyItem(
    {required BuildContext context,
    required IconData icon,
    required String text,
    required GestureTapCallback onTap}) {
  return ListTile(
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        Icon(
          icon,
          color: Colors.black,
        ),
        Padding(
          padding: EdgeInsets.only(left: 35.0),
          child: textGlobalWhiteBold16(context: context, text: text),
        ),
        SizedBox(
          height: 20,
        ),
      ],
    ),
    onTap: onTap,
  );
}

Widget createImageItem(
    {required BuildContext context, required GestureTapCallback onTap}) {
  final validationService2 = Provider.of<UserProvider>(context, listen: false);
  if (validationService2.userState.hasData == true) {
    return ListTile(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          //circleAvatarImage(null,false),
          Padding(
            padding: const EdgeInsets.only(left: 35.0),
            child: textGlobalBlackBold16(
                context: context,
                text: validationService2.userState.data!.name),
          ),
          SizedBox(
            width: 20,
          ),
        ],
      ),
      onTap: onTap,
    );
  } else {
    return Text("");
  }
}

Widget createDrawerHeader(BuildContext context) {
  return ListTile(
    title: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      Icon(
        Icons.person,
        color: Colors.black,
        size: 20,
      ),
      CacheHelper.getData(key: "token") != null
          ? InkWell(
              onTap: () {
                AppNavigator.navigateTo(context, Profile());
              },
              child: textGlobalBlackWhite25(
                  context: context, text: "حسابك الشخصي"))
          : InkWell(
              onTap: () {
                AppNavigator.navigateTo(context, LoginScreen());
              },
              child: textGlobalBlackWhite25(
                  context: context, text: "تسجيل الدخول"),
            ),
      SizedBox(height: 20),
    ]),
  );
}
