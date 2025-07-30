// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_constructors, unused_local_variable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:arafat/UI/view/cart/index.dart';
import 'package:arafat/UI/view/company_info/index.dart';
import 'package:arafat/UI/view/old_order/index.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/shimmer.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/search/search_screen.dart';

import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/provider/company_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';

import 'package:arafat/core/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../drawer.dart';
import 'adds_widget.dart';
import 'categoryWidget.dart';

class HomeScreen extends StatefulWidget {
  static const route = "HomeScreen";

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    final validationService2 =
        Provider.of<CompanyProvider>(context, listen: false);

    validationService.getCat();
    validationService.getPromo();
    validationService2.getCompanyInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Consumer<UserProvider>(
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
                  CacheHelper.getData(key: "token") != null
                      ? createDrawerBodyItem(
                          context: context,
                          icon: Icons.bookmark_border,
                          text: ' الطلبات السابقه',
                          onTap: () {
                            AppNavigator.navigateTo(context, LastOrder());
                          })
                      : const SizedBox.shrink(),

                  createDrawerBodyItem(
                      context: context,
                      icon: Icons.person,
                      text: 'من نحن',
                      onTap: () {
                        AppNavigator.navigateTo(context, Company());
                      }),

                  Consumer<CompanyProvider>(
                      builder: (context, provider, child) {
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
                    "assets/image/ic_launcher.png",
                    height: 180,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
        backgroundColor: AppColor.fillColor,
        title: textGlobalBlackBold16(context: context, text: "الصفحه الرئيسيه"),
        actions: [
          InkWell(
              onTap: () {
                AppNavigator.navigateTo(context, SearchScreen());
              },
              child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.search,
                    color: AppColor.liteBlack,
                  ))),
        ],
      ),

      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/image/Background.png"),
              fit: BoxFit.cover,
            ),
          ),

          child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<CatProvider>(builder: (context, provider, child) {
                if (provider.listPromoGeneralState.hasData) {
                  return AddsWidget();
                } else {
                  return Padding(
                      padding: EdgeInsets.only(top: 0,right: 0,bottom: 0,left: 0),
                      child: Skeleton2(
                        height: 270,
                        width: MediaQuery.of(context).size.width,
                        widthImage: double.infinity,
                        heightImage: 200,
                      ));
                  //    return SizedBox(height: 200,child: Progress());
                }
              }),

              //  customShowAllScreen("تصفح الاقسام", context),
              Consumer<CatProvider>(builder: (context, provider, child) {
                if (provider.listCatGeneralState.hasData) {
                  return CategoryWidget();
                } else {
                  return SingleChildScrollView(
                    child: GridView.builder(
                      primary: true,
                      shrinkWrap: true,
                      addAutomaticKeepAlives: true,
                      scrollDirection: Axis.vertical,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 15,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3),
                      itemBuilder: (context, index) => const NewsCardSkelton(),
                    ),
                  );
                }
              }),

              //      CategoryWidget(),
              //  customShowAllScreen("المنتجات الاكثر طلبا",context),
              // OfferWidget(),
              SizedBox(
                height: 30,
              )
              // customShowAllScreen("الاقتراحات"),
              // SuggestWidget()
            ],
          ),
        ),
      ),
    );
  }
}

customShowAllScreen(title, context) {
  return Container();
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
//     child: Row(
//       children: [
// //const        Icon(Icons.apartment_sharp,color: AppColor.liteBlack,)
//         Image.asset(
//           "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
//           width: 30,
//           height: 30,
//         ),
//         textGlobalBlackBold16(context: context, text: title)
//       ],
//     ),
//   );
}
