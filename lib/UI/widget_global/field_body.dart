// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/core/provider/user_provider.dart';

class FieldBody extends StatelessWidget {
  late String keey;
  late String value;
  FieldBody({Key? key, required this.value, required this.keey}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    textGlobalBlackBold16(context: context, text: keey),
                  ],
                  mainAxisAlignment: MainAxisAlignment.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer<UserProvider>(builder: (context, provider, child) {
                      return Expanded(
                          child: textGlobalBlackNormal16(
                              context: context, text: value));
                    }),
                    ElevatedButton(
                        onPressed: () {},
                        child: const Icon(Icons.arrow_forward_ios)),
                  ],
                ),
              ],
            )),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
