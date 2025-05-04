// ignore_for_file: unnecessary_import, prefer_const_constructors

import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:responsive_framework/responsive_wrapper.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'UI/view/home/home.dart';
import 'UI/view/onBoarding/splash_screen.dart';
import 'core/network/local/cache_helper.dart';
import 'core/provider/company_provider.dart';
import 'core/provider/user_provider.dart';
import 'core/theme/theme.dart';

import 'route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();

//await sqLiteDbProvider.insert(Product(count: 3,time: DateTime.now().toIso8601String(),id: 7,name: "amrsss",image: "",description: "Dddd",price: 12));
//await sqLiteDbProvider.insert(Product(id: 10,count: 4,time: DateTime.now().toIso8601String(),name: "amrsss",image: "",description: "Dddd",price: 12));

  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      // ignore: prefer_const_literals_to_create_immutables
      supportedLocales: [
        Locale('ar'),
        Locale('en'),
      ],
      path: 'assets/lang',
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CatProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => UserProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CompanyProvider(),
        ),
        //create: (_) => LocalizationProvider(),
      ],
      child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: Locale("ar-eg"),
          title: 'عرفات للمنظفات',
          theme: AppTheme.data,
          debugShowCheckedModeBanner: false,
          //home: //SubDepartment(),
          home: SplashScreen(), //SubSubdepartment(id: 12.toString(),),
          //home: LoginScreen(),
          onGenerateRoute: RouteGenerator.generateRoute,
          builder: (context, child) {
            return ResponsiveWrapper.builder(
                BouncingScrollWrapper.builder(context, child!),
                maxWidth: 1200,
                minWidth: 400,
                defaultScale: true,
                breakpoints: [
                  ResponsiveBreakpoint.autoScale(400, name: MOBILE),
                  ResponsiveBreakpoint.autoScale(800, name: TABLET),
                  ResponsiveBreakpoint.resize(1000, name: DESKTOP),
                ],
                background: Container(color: Color(0xFFF5F5F5)));
          }
          // initialRoute: ,
          ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}