// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/subdepartment/index.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/UI/widget/customComponant.dart';
import 'package:arafat/core/model/catageory_model.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';

import 'package:arafat/helper/costant/constant.dart';

class CategoryWidget extends StatelessWidget {
  CategoryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context);
    return Padding(
      padding: addSymmetricPaddingSpace(horizontal: 0, vertical: 0),
      child: GridView.builder(
        itemCount: validationService.listCatGeneralState.data!.length,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              validationService.listSubGeneralState =
                  ProviderGeneralState(waiting: true);
                //  print('id_value=  ${validationService.listCatGeneralState.data![index].id .toString()}');
             AppNavigator.navigateTo(
                  context,

                   SubScreen(
                    id: validationService.listCatGeneralState.data![index].id
                        .toString(),
                    name: validationService
                        .listCatGeneralState.data![index].displayName,
                  ));

              // AppNavigator.navigateTo(
              //     context,
              //     SubSubdepartment(
              //       sortProduct: 0,
              //       id: validationService.listCatGeneralState.data![index].id.toString(),
              //       name: validationService
              //           .listCatGeneralState.data![index].displayName,
              //     ));
            },
            child: Column(
              children: [
                Padding(
                  padding:
                      addSymmetricPaddingSpace(horizontal: 10, vertical: 10),
                  child: validationService
                              .listCatGeneralState.data![index].imageDisplay ==
                          ""
                      ? Image.asset(
                          "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                          width: 90,
                          height: 50,
                          fit: BoxFit.contain,
                        )
                      : Image.memory(
                          validationService
                              .listCatGeneralState.data![index].imageDisplay,
                          width: 100,
                          height: 65,
                          fit: BoxFit.contain,
                        ),
                ),
                textGlobalBlackBold16(
                  context: context,
                  text: validationService
                      .listCatGeneralState.data![index].displayName
                      .toString(),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
