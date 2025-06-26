import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:arafat/helper/costant/constant.dart';

class SubView extends StatelessWidget {
  String mcateg;
  SubView(
      {required this.mcateg});
  @override


  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);
    
    return Padding(
      padding: addSymmetricPaddingSpace(horizontal: 8, vertical: 0),
      child: GridView.builder(
        itemCount: validationService.listSubGeneralState.data!.length,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
        itemBuilder: (context, index) {
          print(validationService.listSubGeneralState.data![index].imageDisply.toString());
          return GestureDetector(
            onTap: () {
              validationService.listproductState =
                  ProviderGeneralState(waiting: true);
              validationService.listCompanyState =
                  ProviderGeneralState(waiting: true);
              AppNavigator.navigateTo(
                  context,
                  SubSubdepartment(
                    sortProduct: 0,
                    id: validationService.listSubGeneralState.data![index].id,
                    name: validationService
                        .listSubGeneralState.data![index].displayName,
                    mcateg: mcateg,
                  ));
                  print("name======${validationService.listSubGeneralState.data![index].displayName}");
            },
            child: Padding(
              padding: EdgeInsets.all(3),
              child: Container(
                decoration: BoxDecoration(
                    color: AppColor
                        .colorLightGray, //new Color.fromRGBO(255, 0, 0, 0.0),
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25.0),
                        bottomLeft: Radius.circular(25.0),
                        bottomRight: Radius.circular(25.0),
                        topRight: Radius.circular(25.0))),
                child: Column(
                  children: [
                    Padding(
                      padding: addSymmetricPaddingSpace(
                          horizontal: 10, vertical: 10),
                      child: validationService.listSubGeneralState.data![index]
                                  .imageDisply ==
                              ""
                          ? Image.asset(
                              "assets/image/5a34f90ce4d7a7.2345556715134210689373.png",
                              width: 70,
                              height: 40,
                              fit: BoxFit.contain,
                            )
                          : Image.memory(
                              validationService
                                  .listSubGeneralState.data![index].imageDisply,
                              width: double.infinity,
                              height: 60,
                              fit: BoxFit.fill,
                            ),
                    ),
                    textGlobalBlackBold16(
                        context: context,
                        text: validationService.listSubGeneralState.data![index].displayName),
                  
                    
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
