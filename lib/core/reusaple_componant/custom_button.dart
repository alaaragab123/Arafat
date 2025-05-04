// ignore_for_file: prefer_const_constructors

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/helper/costant/constant.dart';

Widget customElevatedButtonWithIcon(context,
        {required String title,
        required Function? function,
        bool isUpperCase = true,
        bool showSpacing = true,
        Color backGroundColor = Colors.grey,
        Color color = Colors.white,
        double? width,
        double? height,
        Widget? rightIcon,
        Widget? leftIcon,
        double radius = 10,
        bool showCustomRadius = false,
        BorderRadiusGeometry? borderRadius}) =>
    SizedBox(
      height: height ?? 50.0,
      width: width,
      child: ElevatedButton(
        clipBehavior: Clip.hardEdge,
        onPressed: function == null ? null : () => function(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            rightIcon ?? SizedBox.shrink(),
            showSpacing ? Spacer() : SizedBox.shrink(),
            Padding(
              padding: addSymmetricPaddingSpace(vertical: 0, horizontal: 0),
              child: AutoSizeText(title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.tajawal(
                    color: color,
                    fontWeight: FontWeight.bold,
                  )),
            ),
            showSpacing ? Spacer() : SizedBox.shrink(),
            leftIcon ?? SizedBox.shrink()
          ],
        ),
        style: ElevatedButton.styleFrom(
            foregroundColor: color, backgroundColor: backGroundColor, elevation: 0,
            textStyle: Theme.of(context).textTheme.titleLarge,
            shape: RoundedRectangleBorder(
                borderRadius: showCustomRadius
                    ? borderRadius ?? BorderRadius.circular(5)
                    : BorderRadius.circular(radius))),
      ),
    );

customAcceptTerms(context,
    {required ValueChanged<bool>? onChanged, required bool value}) {
  return Row(
    children: [
      Checkbox(
          activeColor: AppColor.primaryColor,
          value: value,
          onChanged: (value) => onChanged),
      InkWell(
          onTap: () {
            // NavigationRout.navigatorTo(
            //     context, TermsAndCondition("1"));
          },
          child: Row(
            children: [
              Text(
                "accept",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              addHorizontalSpace(w: 5),
              Text(
                "terms and condition",
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: AppColor.primaryColor,
                    decoration: TextDecoration.underline),
              )
            ],
          ))
    ],
  );
}

customTextOrIconButton({required function, label}) {
  return TextButton(child: label ?? Container(), onPressed: () => function());
}
