import 'package:arafat/core/network/remote/serviceshandler.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:arafat/core/data/user_data.dart';
import 'package:arafat/core/model/lookups_model.dart';
import 'package:arafat/core/model/providergeneralstate.dart';
import 'package:arafat/core/model/user_model.dart';
import 'package:arafat/core/model/valdaition_item.dart';

class UserProvider extends ChangeNotifier {
  late ProviderGeneralState<List<LookUpsModel>> listGeneralState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<LookUpsModel>> listCountryLookUPState =
      ProviderGeneralState(waiting: true);
  late ProviderGeneralState<List<LookUpsModel>> listStateLookUPState =
      ProviderGeneralState(waiting: true);

  late ProviderGeneralState<UserModel> userState =
      ProviderGeneralState(waiting: true);

  // late ProviderGeneralState<List <LookUpsModel>> listGeneralCountery=ProviderGeneralState(waiting: true);
  UserData userData = UserData();
  LookUpsModel country = LookUpsModel(id: 12, name: "");
  LookUpsModel state = LookUpsModel(id: 12, name: "");
  bool isLoading = false;

  listen() {
    notifyListeners();
  }

  getUserprofile() async {
    UserModel userModel;
    userModel = await userData.getUserProfile();
    print(userModel);
    userState = ProviderGeneralState(hasData: true, data: userModel);

    notifyListeners();
    return 200;
  }

  getLookupsCountry(String x) async {
    List<LookUpsModel> getCountry = [];

    getCountry = await userData.getCountery(x);
    print("////////////");
    print(getCountry);

    listCountryLookUPState =
        ProviderGeneralState(data: getCountry, hasData: true);

    return 200;
  }

  getLookupsState(String x) async {
    List<LookUpsModel> getCountry = [];

    getCountry = await userData.getCountery(x);
    print("////////////");
    print(getCountry);

    listStateLookUPState =
        ProviderGeneralState(data: getCountry, hasData: true);
  }

  validateEmail(String value) {
    value = value.trim().toString();
    String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return false;
    } else if (!regExp.hasMatch(value)) {
      return false;
    } else {
      return true;
    }
  }

  validateMobile(String value) {
    String pattern = r'(^[0-9]*$)';
    RegExp regExp = RegExp(pattern);
    if (value.replaceAll(" ", "").isEmpty) {
      return false;
    } else if (!regExp.hasMatch(value.replaceAll(" ", ""))) {
      return false;
    }
    return true;
  }

  late ValidationItem nameValdationItem =
      ValidationItem(error: "", vasibilty: false, value: "");
  late ValidationItem emailValdationItem =
      ValidationItem(error: "", vasibilty: false, value: "");
  late ValidationItem phoneValdationItem =
      ValidationItem(error: "", vasibilty: false, value: "");
  late ValidationItem streetValdationItem =
      ValidationItem(error: "", vasibilty: false, value: "");
  late ValidationItem passwordValdationItem =
      ValidationItem(error: "", vasibilty: false, value: "");
  //late ValidationItem password;

  bool validatePassword(String value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    RegExp regExp = new RegExp(pattern);
    return regExp.hasMatch(value);
  }

  List<ValidationItem> valdation = [];
  int selectedSalesPersonId = 0;
  List<Map<String, dynamic>> salesPersonsList = [];
  createCustomer(
      {required String password,
      required String name,
      required String street,
      email,
      phone}) async {
    valdation = [];
    if (name.isEmpty) {
      nameValdationItem = ValidationItem(
          value: name, error: "يرجي ادخال الاسم", vasibilty: true);
      valdation.add(nameValdationItem);
    }

    if (validateMobile(phone) == false) {
      phoneValdationItem = ValidationItem(
          value: phone,
          error: "يرجي ادخال رقم التليفون مكون من١١ رقم",
          vasibilty: true);
      valdation.add(phoneValdationItem);
    }

    // if (validateEmail(email) == false) {
    //   emailValdationItem = ValidationItem(
    //       value: email,
    //       error: "يرجي ادخال رقم التليفون مكون من١١ رقم",
    //       vasibilty: true);
    //   valdation.add(emailValdationItem);
    // }

    if (street.isEmpty) {
      streetValdationItem = ValidationItem(
          value: street,
          error: "يرجي ادخال رقم التليفون مكون من١١ رقم",
          vasibilty: true);
      valdation.add(streetValdationItem);
    }
    if (password.isEmpty) {
      passwordValdationItem = ValidationItem(
          value: street,
          error: "يرجي ادخال رقم التليفون مكون من١١ رقم",
          vasibilty: true);
      valdation.add(passwordValdationItem);
    }

    if (valdation.isEmpty) {
      UserModel userModel = UserModel(
          name: name,
          lang: 12.0,
          //password: "",
          deliveryCost: "",
          email: email,
          id: 0,
          deliveryItem: 9,
          lat: 13.0,
          countryName: country.name,
          stateId: state.id,
          countryId: country.id,
          phone: phone,
          stateName: state.name,
          street: street,
          userId: selectedSalesPersonId,
      );
      var response = await userData.createCustomer(userModel, password);

      return response;
    } else {
      notifyListeners();
      return 1;
    }
  }

  Future<void> getSalesPersons() async {
    var response = await ServicesHandler().getService(urlSuffix: "get_salespersons");
    salesPersonsList = List<Map<String, dynamic>>.from(response['result']);
    notifyListeners();
  }

  updateCustomer() async {
    var response = await userData.updateCustomer(userState.data!);
    notifyListeners();
    return response;
  }

  loginCustomer({password, mobile}) async {
    var response = await userData.loginCustomer(mobile, password);
    return response;
  }
}
