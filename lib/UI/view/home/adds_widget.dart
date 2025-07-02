import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/network_image.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';

class AddsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    return InkWell(
      onTap: () {
        validationService.listproductState =
            ProviderGeneralState(waiting: true);
        AppNavigator.navigateTo(
            context,
            SubSubdepartment(
              sortProduct: 2,
              id: "",
              name: "العروض",
              mcateg: '',
            ));
      },
      child: ImageSlideshow(
        width: double.infinity,

        initialPage: 0,
        indicatorColor: Colors.blue,
        indicatorBackgroundColor: Colors.grey,
        onPageChanged: (value) {
          debugPrint('Page changed: $value');
        },
        children: [
//      Image.network(validationService.listPromoGeneralState.data![0].imageDisplay),
//ImageNet(url: validationService.listPromoGeneralState.data![0].imageDisplay),

          for (int i = 0;
              i < validationService.listPromoGeneralState.data!.length;
              i++)
            validationService.listPromoGeneralState.data![i].imageDisplay == ""
                ? Image.asset(
                    'assets/image/homee.png',

              width: double.infinity,
              fit: BoxFit.fill,
                  )
                : Image.memory(validationService
                    .listPromoGeneralState.data![i].imageDisplay),
        ],
      ),
    );
  }
}
