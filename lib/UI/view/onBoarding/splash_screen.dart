import 'package:flutter/material.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/UI/view/user/login.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/helper/globle.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void switchFirstPage(context) {
    AppNavigator.navigateAllNameOf(context, HomeScreen.route);
  }

  void initState() {
    Future.delayed(
        const Duration(
          seconds: 5,
        ), () {
      return switchFirstPage(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: Container(
          height: MediaQuery.of(context).size.height,
          color: AppColor.white,
          width: size.width,
          child: Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/image/ty.jpg',
                    fit: BoxFit.cover,
                    height: 130,
                  ),
                  SizedBox(height: 10,),
                  Text('عرفات للمنظفات',style: TextStyle(fontSize: 23,fontWeight: FontWeight.w800),),
                  CircularProgressIndicator(
                    color: AppColor.white,
                  )
                ],
              ))),
        ),
      ),
    );
  }
}
