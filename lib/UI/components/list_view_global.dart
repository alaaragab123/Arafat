import 'package:flutter/material.dart';
import 'package:arafat/UI/components/textGlobal.dart';

class ViewList extends StatelessWidget {
  List<Object>? list;
  ViewList(this.list);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ListView.builder(
      itemCount: list!.length,
      itemBuilder: (context, i) {
        return textGlobalBlackBold16(context: context, text: list![i]);
      },
    );
  }
}
