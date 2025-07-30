import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/displaysnackbar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/components/textGlobal.dart';
import 'package:arafat/UI/view/auth/login.dart';
import 'package:arafat/core/provider/user_provider.dart';
import 'package:arafat/core/reusaple_componant/custom_button.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/theme/app_colors.dart';
import 'custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
  @override
  SignUpScreenState createState() => SignUpScreenState();
}

class SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  final TextEditingController controllerPhone = TextEditingController();
  final TextEditingController controllerStreet = TextEditingController();
  final TextEditingController controllerEmail = TextEditingController();
  //final TextEditingController  controller
  late UserProvider validationService;
  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   validationService = Provider.of<UserProvider>(context, listen: false);
  //
  //   validationService.getSalesPersons();
  //   validationService.getLookupsCountry("country");
  //   validationService.getLookupsState("state");
  // }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    init();
  }

  init() async {
    final validationService = Provider.of<UserProvider>(context, listen: false);

    // استدعاء المناديب
    await validationService.getSalesPersons();

    // استدعاء بيانات الدول
    await validationService.getLookupsCountry("country");

    // استدعاء بيانات المناطق
    await validationService.getLookupsState("state");
  }


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final validationService = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: barPage(context, " انشاء حساب", 0),
      // padding: EdgeInsets.zero,
      // showAppBar: false,
      body: ModalProgressHUD(
          inAsyncCall: Provider.of<UserProvider>(context).isLoading,
          child: Consumer<UserProvider>(builder: (context, provider, child) {
            return Container(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                        padding: const EdgeInsets.all(20),
                        child: textField(
                          controller: controllerName,
                          hintText: "الاسم بالكامل",
                          icon: Icons.person,
                        )),
                    SizedBox(
                      height: 10,
                    ),
                    validationService.nameValdationItem.vasibilty == true
                        ? textGlobalBlackNormal16(
                            context: context, text: "يرجي اذخال الاسم ")
                        : SizedBox(
                            height: 0,
                          ),
                    Padding(
                        padding: const EdgeInsets.all(20),
                        child: textField(
                          controller: controllerEmail,
                          hintText: "الايميل",
                          icon: Icons.email,
                        )),
                    SizedBox(
                      height: 10,
                    ),

                    // validationService.emailValdationItem.vasibilty == true
                    //     ? textGlobalBlackNormal16(
                    //         context: context, text: "يرجي اذخال الايميل صحيح")
                    //     : SizedBox(
                    //         height: 0,
                    //       ),
                    Padding(
                        padding: const EdgeInsets.all(20),
                        child: textField(
                          controller: controllerPassword,
                          hintText: "كلمه السر",
                          icon: Icons.password,
                        )),
//Expanded(child: Container(color: Colors.white,)),
                    validationService.passwordValdationItem.vasibilty == true
                        ? textGlobalBlackNormal16(
                            context: context,
                            text: "يرجي اذخال الباسورد مكون من ٨ حروف وارقام ")
                        : SizedBox(
                            height: 0,
                          ),
                    const SizedBox(
                      height: 10,
                    ),

                    Padding(
                        padding: const EdgeInsets.all(20),
                        child: textField(
                          controller: controllerPhone,
                          hintText: "رقم التليفون",
                          icon: Icons.phone,
                        )),

                    const SizedBox(
                      height: 10,
                    ),
                    validationService.phoneValdationItem.vasibilty == true
                        ? textGlobalBlackNormal16(
                            context: context,
                            text:
                                "يرجي اذخال رقم التليفون صحيح  مكون من ١١ رقم")
                        : SizedBox(
                            height: 0,
                          ),
                    Padding(
                        padding: const EdgeInsets.all(20),
                        child: textField(
                          controller: controllerStreet,
                          hintText: "الشارع",
                          icon: Icons.location_city,
                        )),
//Expanded(child: Container(color: Colors.white,)),
                    validationService.streetValdationItem.vasibilty == true
                        ? textGlobalBlackNormal16(
                            context: context, text: "يرجي اذخال اسم الشارع ")
                        : SizedBox(
                            height: 0,
                          ),
                    const SizedBox(
                      height: 10,
                    ),
                    Field(
                      value: "المدينة",
                      keey: validationService.country.name,
                      funtion: () async {
                        // print("vvvvv");

                        if (validationService.listCountryLookUPState.hasData ==
                            true) {
                          validationService.listGeneralState =
                              validationService.listCountryLookUPState;
                          bottomSheetGlobal(context: context, flag: true);
                        }
                      },
                      flag: true,
                    ),

                    Field(
                        flag: false,
                        value: "المنطقة",
                        keey: validationService.state.name,
                        funtion: () async {
                          if (validationService.listStateLookUPState.hasData ==
                              true) {
                            validationService.listGeneralState =
                                validationService.listStateLookUPState;

                            bottomSheetGlobal(context: context, flag: false);
                          }
                        }),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Consumer<UserProvider>(
                        builder: (context, provider, child) {
                          return DropdownButtonFormField<int>(
                            decoration: InputDecoration(
                              labelText: 'اختر المندوب',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            value: provider.selectedSalesPersonId == 0 ? null : provider.selectedSalesPersonId,
                            items: provider.salesPersonsList.map((salesPerson) {
                              return DropdownMenuItem<int>(
                                value: salesPerson['id'],
                                child: Text(salesPerson['name']),
                              );
                            }).toList(),
                            onChanged: (value) {
                              provider.selectedSalesPersonId = value!;
                              provider.notifyListeners();
                            },
                          );
                        },
                      ),
                    ),



                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: customElevatedButtonWithIcon(context,
                          title: "تسجيل ", function: () async {
                        var response = await validationService.createCustomer(
                            email: controllerEmail.text,
                            name: controllerName.text,
                            street: controllerStreet.text,
                            password: controllerPassword.text,
                            phone: controllerPhone.text);
                        switch (response) {
                          case 1:
                            displaySnackBar(context, "يرجي مراجعه البيانات");
                            break;
                          case 100:
                            displaySnackBar(context, "تم تسجيل الحساب من قبل ");
                            break;
                          case 200:
                            AppNavigator.navigateTo(context, LoginScreen());
                            displaySnackBar(context, "تم تسجيل الحساب  ");
                            break;
                        }
                        return response;
                      },
                          height: 45,
                          color: AppColor.fillColor,
                          backGroundColor: AppColor.liteBlack),
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    // customShowAllScreen("الاقتراحات"),
                    // SuggestWidget()
                  ],
                ),
              ),
            );
          })),
    );
  }
}

class Field extends StatelessWidget {
  late String keey;
  late String value;
  Function funtion;
  bool flag;

  Field(
      {required this.value,
      required this.keey,
      required this.funtion,
      required this.flag});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    textGlobalBlackBold16(context: context, text: value),
                  ],
                  mainAxisAlignment: MainAxisAlignment.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer<UserProvider>(builder: (context, provider, child) {
                      return textGlobalBlackNormal16(
                          context: context,
                          text: flag == true
                              ? provider.country.name
                              : provider.state.name);
                    }),
                    ElevatedButton(
                        onPressed: () {
                          funtion();
                        },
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
                          print(validationService.state.id);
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
