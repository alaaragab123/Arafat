import 'package:arafat/UI/view/auth/login.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void showLoginDialog(BuildContext context) async {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(
          'تسجيل الدخول',
          style: GoogleFonts.tajawal(
            color: AppColor.liteBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'يرجى تسجيل الدخول للمتابعة',
          style: GoogleFonts.tajawal(
            color: AppColor.liteBlack,
            fontWeight: FontWeight.normal,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              'الغاء',
              style: GoogleFonts.tajawal(
                color: AppColor.liteBlack,
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          TextButton(
            child: Text(
              'تسجيل الدخول',
              style: GoogleFonts.tajawal(
                color: AppColor.liteBlack,
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              AppNavigator.navigateTo(context, LoginScreen());
            },
          ),
        ],
      );
    },
  );
}
