import 'package:shared_preferences/shared_preferences.dart';
import 'package:arafat/core/model/lookups_model.dart';
import 'package:arafat/core/model/user_model.dart';
import 'package:arafat/core/network/local/cache_helper.dart';
import 'package:arafat/core/network/remote/serviceshandler.dart';

class UserData {
  getUserProfile() async {
    String? token = CacheHelper.getData(key: "token");
    print(token);
    var response = await ServicesHandler().getService(
        urlSuffix: "login_customer_token?token=${token.toString()}");
    print(response);
    UserModel userModel = UserModel.fromJson(response["result"][0]);
    return userModel;
  }

  getCountery(url) async {
    List<LookUpsModel> listCountery = [];
    var response = await ServicesHandler().getService(urlSuffix: url);
    response["result"].forEach((v) {
      LookUpsModel lookUpsModel = LookUpsModel.fromJson(v);
      listCountery.add(lookUpsModel);
    });
    return listCountery;
  }

  updateCustomer(UserModel userModel) async {
    try {
      String password = await CacheHelper.getData(key: "password");
      var response = await ServicesHandler().getService(
          urlSuffix:
              "update_customer?name=${userModel.name}&phone=${userModel.phone}&country_id=&state_id=${userModel.stateId}&street=${userModel.street} &partner_latitude&partner_longitude&cus_pass=${password}&email=${userModel.email}");

      print(response);
      return 200;
    } catch (ex) {
      rethrow;
    }
  }

  createCustomer(UserModel userModel, password) async {
    try {
      var response = await ServicesHandler().postService(
          urlSuffix:
              "create_customer?name=${userModel.name}&phone=${userModel.phone}&"
              "country_id=${userModel.countryId}&state_id=${userModel.stateId}&"
              "street=${userModel.street}&partner_latitude=${userModel.lat.toString()}"
              "&partner_longitude=${userModel.lang.toString()}&"
              "cus_pass=${password.toString()}&email=${userModel.email}");

      if (response["result"] == "Already exist") {
        return 100;
      } else {
        // await  CacheHelper.saveData(key: "token", value: response["result"][0]["cus_token"]);
        //String token=await CacheHelper.getData(key: "token");
        //print(token);
        return 200;
      }
    } catch (ex) {
      rethrow;
    }
  }

  loginCustomer(mobile, password) async {
    try {
      var response = await ServicesHandler().getService(
          urlSuffix:
              "login_customer_mobile?mobile=${mobile.toString()}&cus_pass=${password.toString()}");
      print(response);
      if (response["result"] == "Not exist") {
        return 100;
      } else {
        await CacheHelper.saveData(
            key: "token", value: response["result"][0]["cus_token"]);
        await CacheHelper.saveData(key: "password", value: password);
        await CacheHelper.saveData(
            key: "id", value: response["result"][0]["id"]);
        print("id");
        int id = await CacheHelper.getData(key: "id");
        print(id);
        return 200;
      }
    } catch (ex) {
      rethrow;
    }
  }
}


