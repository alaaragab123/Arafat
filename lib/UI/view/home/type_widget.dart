// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/core/theme/custom_text_style.dart';

class TypeWidget extends StatelessWidget {
  TypeWidget({Key? key}) : super(key: key);
  List<String> categoryType = ["عرض سعر", "طلب مقايسة", "الموردين"];

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -30),
      child: SizedBox(
        height: 60,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: categoryType.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              constraints: const BoxConstraints(
                  minWidth: 120, maxHeight: 60, minHeight: 60),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    categoryType.elementAt(index).toString(),
                    style:
                        textStyleS20Bold(context).copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.centerLeft,
                  colors: [
                    Color(0xfffa7e1b),
                    Color(0xffff5800),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
