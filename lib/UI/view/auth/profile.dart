import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/widget_global/field_body.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/theme/app_colors.dart';

import 'custom_text_field.dart';

class Profile extends StatefulWidget {
  @override
  ProfileState createState() => ProfileState();
}

final TextEditingController controllerEmail = TextEditingController();

class ProfileState extends State<Profile> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    final validationService = Provider.of<UserProvider>(context, listen: false);

     await validationService.getUserprofile();


    await validationService.getLookupsState("state");
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ProfileBody();
  }
}

class ProfileBody extends StatelessWidget {
  //final TextEditingController  controller

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Consumer<UserProvider>(builder: (context, provider, child) {
      if (provider.userState.hasData) {
        return Scaffold(
          appBar: barPage(context, "حسابك الشخصي", 0),
          // padding: EdgeInsets.zero,
          // showAppBar: false,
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
              Container(

                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Field(
                        value: provider.userState.data!.name,
                        keey: "الاسم الشخصي",
                        index: 0,
                      ),
                      Field(
                        value: provider.userState.data!.email,
                        keey: "الايميل",
                        index: 1,
                      ),
                      //    Field(value: provider.userState.data!.countryName, keey: "الدوله",index: 3),
                      //  Field(value: provider.userState.data!.stateName, keey: "المحافظه",index: 2,),
                      Field(
                        value: provider.userState.data!.street,
                        keey: "الشارع",
                        index: 4,
                      ),
                      Field(
                        value: provider.userState.data!.stateName,
                        keey: "المنطقة",
                        index: 3,
                      ),

                      Field(
                        value: provider.userState.data!.phone,
                        keey: "التليفون",
                        index: 2,
                      ),

                      // customShowAllScreen("الاقتراحات"),
                      // SuggestWidget()
                    ],
                  ),
                ),
              ),
            ],
          )
        );
      } else {
        return Progress();
      }
    });
  }
}

class Field extends StatelessWidget {
  late String keey;
  late String value;
  late int index;

  Field({required this.value, required this.keey, required this.index});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final validationService = Provider.of<UserProvider>(context, listen: false);

    return InkWell(
      onTap: () {
        switch (index) {
          case 0:
            controllerEmail.text = validationService.userState.data!.name;
            confirmRegister(context, index, " تعديل الاسم الشخصي");
            //MyStatelessWidget(index: index,hint: "تعديل الاسم");
            //   bottomSheetGlobadl(context: context,body: sheetUpdate(0,context,"الاسم"),height: MediaQuery.of(context).size.height*.65);
            break;
          case 1:
            displaySnackBar(context, "لايمكنك تعديل الايميل");
            break;
          case 2:
            controllerEmail.text = validationService.userState.data!.phone;
            confirmRegister(context, index, "تغيير رقم التليفون");
            break;
          case 4:
            controllerEmail.text = validationService.userState.data!.street;
            confirmRegister(context, index, " تعديل الشارع ");
            // bottomSheetGlobadl(context: context,body: sheetUpdate(4,context,"الشارع"),height: MediaQuery.of(context).size.height*.65);
            break;
          case 3:
            // controllerEmail.text = validationService.userState.data!.stateName;
            // confirmRegister(context, index, " تعديل المنطقة ");
            bottomSheetGlobal(context: context, flag: false);

            // bottomSheetGlobadl(
            //     context: context,
            //     body: sheetUpdate(3, context, "تعديل المنطقة "),
            //     height: MediaQuery.of(context).size.height * .65);
            break;
        }
      },
      child: FieldBody(value: value, keey: keey),
    );
  }
}

confirmRegister(context, index, hint) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: AppColor.liteBlack,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(32.0))),
        title: Text(
          hint,
          textAlign: TextAlign.center,
        ),
        contentTextStyle: GoogleFonts.tajawal(
          color: AppColor.white,
          fontWeight: FontWeight.bold,
          fontSize: 17,
        ),
        contentPadding: EdgeInsets.all(0),
        actionsAlignment: MainAxisAlignment.center,
        scrollable: true,
        titleTextStyle: GoogleFonts.tajawal(
          color: AppColor.white,
          fontWeight: FontWeight.bold,
          fontSize: 17,
        ),
        content: Container(
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: AppColor.liteBlack,
            borderRadius: BorderRadius.all(const Radius.circular(32.0)),
          ),
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: textField(
                controller: controllerEmail,
                hintText: hint,
              )),
        ),
        actions: <Widget>[
          ElevatedButton(
            onPressed: () async {
              final validationService =
                  Provider.of<UserProvider>(context, listen: false);
              switch (index) {
                case 0:
                  validationService.userState.data!.name = controllerEmail.text;
                  break;
                case 2:
                  validationService.userState.data!.phone =
                      controllerEmail.text;
                  break;
                case 4:
                  validationService.userState.data!.street =
                      controllerEmail.text;
                  break;
                case 3:
                  validationService.userState.data!.stateName =
                      controllerEmail.text;
                  break;
              }
              var response = await validationService.updateCustomer();
              if (response == 200) {
                Navigator.of(context).pop();
              }
            },
            child: Text("تاكيد",
                style: GoogleFonts.tajawal(
                  color: AppColor.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                )),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
            },
            child: Text(
              "الغاء",
              style: GoogleFonts.tajawal(
                color: AppColor.white,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ),
        ],
      );
    },
  );
}

sheetUpdate(index, context, hint) {
  return Column(
    children: [
      Padding(
          padding: const EdgeInsets.all(20),
          child: textField(
            controller: controllerEmail,
            hintText: hint,
            icon: Icons.edit,
          )),
      Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: customElevatedButtonWithIcon(context, title: "تعديل",
            function: () async {
          final validationService =
              Provider.of<UserProvider>(context, listen: false);
          switch (index) {
            case 0:
              validationService.userState.data!.name = controllerEmail.text;
              break;
            case 2:
              validationService.userState.data!.phone = controllerEmail.text;
              break;
            case 4:
              validationService.userState.data!.street = controllerEmail.text;
              break;
            case 3:
              validationService.userState.data!.stateName =
                  controllerEmail.text;
              break;
          }
          var response = await validationService.updateCustomer();
          if (response == 200) {
            Navigator.of(context).pop();
          }
        },
            height: 45,
            color: AppColor.fillColor,
            backGroundColor: Colors.black),
      )
    ],
  );
}

bottomSheetGlobadl(
    {required BuildContext context, required Widget body, required height}) {
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      elevation: 0,
      barrierColor: Colors.black.withAlpha(1),
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
                height: height,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
                child: Center(
                  child: SingleChildScrollView(
                      child: Column(
                          mainAxisSize: MainAxisSize.min, children: [body])),
                )),
          ));
}

bottomSheetGlobal({required BuildContext context, required bool flag}) {
  return showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      elevation: 0,
      barrierColor: Colors.black.withAlpha(1),
      backgroundColor: Colors.transparent,
      builder: (context) {
        final validationService =
            Provider.of<UserProvider>(context, listen: false);
        validationService.listGeneralState =
            validationService.listStateLookUPState;
        if (validationService.listGeneralState.hasData == true) {
          return Container(
            padding: EdgeInsets.only(top: 30),
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(25.0)),
            ),
            child: Center(
                child: Padding(
              padding: EdgeInsets.only(top: 100),
              child: ListView.builder(
                  itemCount: validationService.listGeneralState.data!.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 10, bottom: 10),
                      child: customElevatedButtonWithIcon(context,
                          title: validationService.listGeneralState.data![index]
                              .name, function: () {
                        if (flag == true) {
                          validationService.country =
                              validationService.listGeneralState.data![index];
                          print(validationService.country.id);
                          validationService.listen();
                        } else {
                          validationService.state =
                              validationService.listGeneralState.data![index];
                          validationService.listen();

                          validationService.userState.data!.stateId =
                              validationService.state.id;
                          validationService.userState.data!.stateName =
                              validationService.state.name;
                          validationService.updateCustomer();
                        }
                        Navigator.of(context).pop();
                      },
                          height: 45,
                          color: AppColor.fillColor,
                          backGroundColor: Colors.black),
                    );
                  }),
            )),
          );
        } else {
          return Progress();
        }
      });
}
