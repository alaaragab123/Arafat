import 'package:flutter/material.dart';
import 'package:arafat/core/theme/custom_text_style.dart';

class ItemProductWidget extends StatelessWidget {
  const ItemProductWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), border: Border.all()),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/images/product/cable.jpg",
                  fit: BoxFit.cover,
                  height: 210,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                child: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    )),
              )
            ],
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        Text(
          "خلاط حوض مزدوج",
          style: textStyleS17Normal(context),
        ),
        Text(
          "النص كملاحظة",
          style: textStyleS17small(context),
        )
      ],
    );
  }
}
