import 'package:flutter/material.dart';
import 'package:arafat/UI/view/product/product_details.dart';
import 'package:arafat/UI/view/user/login.dart';

import 'UI/view/home/home.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Getting arguments passed in while calling Navigator.pushNamed
    // final args = settings.arguments;
    switch (settings.name) {
      //case LoginScreen.route:
      //return MaterialPageRoute(builder: (_) => LoginScreen());

      case HomeScreen.route:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      default:
        return MaterialPageRoute(
            builder: (_) =>
                // ignore: prefer_const_constructors
                Scaffold(body: SafeArea(child: Text('Route Error'))));
    }
  }
}
