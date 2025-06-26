import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arafat/UI/components/app_bar.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/UI/widget_global/field_body.dart';
import 'package:arafat/core/provider/company_provider.dart';

class Company extends StatefulWidget {
  @override
  CompanyState createState() => CompanyState();
}

class CompanyState extends State<Company> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    final validationService =
        Provider.of<CompanyProvider>(context, listen: false);

    await validationService.getCompanyInfo();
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

    return Consumer<CompanyProvider>(builder: (context, provider, child) {
      if (provider.companyGeneralState.hasData) {
        return Scaffold(
          appBar: barPage(context, "عن الشركه", 0),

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
                      FieldBody(
                        value: provider.companyGeneralState.data!.name,
                        keey: "اسم الشركه",
                      ),
                      FieldBody(
                          value: provider.companyGeneralState.data!.website,
                          keey: "ويب سايت"),
                      FieldBody(
                        value: provider.companyGeneralState.data!.street,
                        keey: "الشارع",
                      ),
                      FieldBody(
                        value: provider.companyGeneralState.data!.phone,
                        keey: "التليفون",
                      ),
                      FieldBody(
                        value: provider.companyGeneralState.data!.city,
                        keey: "المدينه",
                      ),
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
