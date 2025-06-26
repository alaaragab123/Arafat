import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/UI/widget_global/field_body.dart';
import 'package:arafat/core/provider/cata_provider.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailsOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final validationService = Provider.of<CatProvider>(context, listen: false);

    return Scaffold(
      appBar: barPage(context, "تفاصيل الاوردر", 0),
      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/image/Background.png"),
                fit: BoxFit.cover, // خليها cover علشان تملى الشاشة كلها
              ),
            ),
          ),
          Consumer<UserProvider>(
            builder: (context, provider, child) {
              if (provider.userState.hasData) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      FieldBody(
                        value: validationService.finalPrice.toString(),
                        keey: " تكلفة الاوردر قبل الخصم",
                      ),
                      FieldBody(
                        value: validationService.finalPriceList.toString(),
                        keey: " تكلفة الاوردر بعد الخصم",
                      ),
                      FieldBody(
                        value: provider.userState.data!.deliveryCost,
                        keey: "تكلفة التوصيل",
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: customElevatedButtonWithIcon(
                          context,
                          title: "تاكيد الطلب",
                          function: () async {
                            _showLoadingDialog(context);

                            final validationService =
                            Provider.of<CatProvider>(context, listen: false);
                            final validationService2 =
                            Provider.of<UserProvider>(context, listen: false);

                            var response = await validationService.salesOrder(
                              provider.userState.data!.id,
                              validationService2.userState.data!.deliveryCost,
                              validationService2.userState.data!.deliveryItem,
                            );

                            Navigator.pop(context);

                            if (response == 200) {
                              _showSuccessDialog(context);
                            }
                          },
                          height: 45,
                          color: AppColor.fillColor,
                          backGroundColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Progress();
              }
            },
          ),
        ],
      )
    );
  }
}

void _showLoadingDialog(BuildContext context) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Text("جاري إرسال الأوردر..."),
          ],
        ),
      );
    },
  );
}

void _showSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("تم طلب الأوردر بنجاح"),
        content: Text("! يمكنك الذهاب للتسوق مرة أخرى."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              AppNavigator.navigateTo(context, HomeScreen());
            },
            child: Text("حسناً"),
          ),
        ],
      );
    },
  );
}
