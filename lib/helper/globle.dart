// ignore_for_file: avoid_print, unnecessary_new

import 'dart:convert';
import 'package:arafat/core/model/user_model.dart';
import 'package:arafat/core/network/local/cache_helper.dart';

///User Global
///================= --------- get user When open application and assign it it in [ currentUser ] to user it in all app --------- =================
UserModel? currentUser;

getCurrentUser() {
  print(CacheHelper.sharedPreferences.containsKey('current_user'));
  print(CacheHelper.sharedPreferences.clear());
  if (CacheHelper.sharedPreferences.containsKey('current_user')) {
    currentUser = UserModel.fromJson(
        json.decode(CacheHelper.getData(key: 'current_user')));
  }
  return currentUser;
}

void setCurrentUser(jsonString) async {
  try {
    if (jsonString != null) {
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      await CacheHelper.saveData(
          key: 'current_user', value: json.encode(jsonString));
    }
  } catch (e) {
    print(e.toString());
    throw new Exception(e);
  }
}

///=========================================