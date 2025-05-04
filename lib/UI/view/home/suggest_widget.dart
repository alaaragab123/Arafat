import 'package:flutter/material.dart';
import 'package:arafat/UI/widget/item_product_widget.dart';
import 'package:arafat/helper/costant/constant.dart';

class SuggestWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: addSymmetricPaddingSpace(vertical: 20, horizontal: 10),
      child: GridView.builder(
        itemCount: 5,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            mainAxisExtent: 280,
            childAspectRatio: 1.52),
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return const ItemProductWidget();
        },
      ),
    );
  }
}
