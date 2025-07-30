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
    String userIdParam = "&user_id=${userModel.userId == 0 ? '' : userModel.userId}";

    try {
      var response = await ServicesHandler().postService(
          urlSuffix:
              "create_customer?name=${userModel.name}&phone=${userModel.phone}&"
              "country_id=${userModel.countryId}&state_id=${userModel.stateId}&"
              "street=${userModel.street}&partner_latitude=${userModel.lat.toString()}"
              "&partner_longitude=${userModel.lang.toString()}&"
              "cus_pass=${password.toString()}&email=${userModel.email}"
              "${userIdParam}"
      );

      if (response["result"] == "Already exist") {
        return 100;
      } else {
        var userIdField = response["result"][0]["user_id"];

        if (userIdField is List && userIdField.isNotEmpty) {
          int userId = userIdField[0];
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('user_id', userId);
          return 200;
        } else if (userIdField is int) {
          // في حالة نادرة user_id ممكن يبقى int على طول
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('user_id', userIdField);
          return 200;
        } else {
          // لو user_id = false أو أي قيمة غير متوقعة
          print("⚠️ user_id is not valid: $userIdField");
          return 200; // العميل اتسجل، بس مفيش user_id
        }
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
        final prefs = await SharedPreferences.getInstance();
        final dynamic userIdData = response["result"][0]["user_id"];

        if (userIdData is List && userIdData.isNotEmpty) {
          int userId = userIdData[0];
          await prefs.setInt('user_id', userId);
        } else {
          await prefs.remove('user_id'); // أو setInt('user_id', 0) حسب استخدامك
        }

        return 200;
      }
    } catch (ex) {
      rethrow;
    }
  }
}


