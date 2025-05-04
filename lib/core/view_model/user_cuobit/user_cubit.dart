// ignore_for_file: non_constant_identifier_names, unused_local_variable


/*mport 'package:flutter/material.dart';

import 'package:arafat/UI/view/home/home.dart';
import 'package:arafat/core/model/user_model.dart';
import 'package:arafat/core/network/remote/remote.dart';
import 'package:arafat/core/network/remote/serviceshandler.dart';
import 'package:arafat/core/reusaple_componant/navigator.dart';
import 'package:arafat/core/reusaple_componant/show_toaster.dart';
import 'package:arafat/core/view_model/user_cuobit/user_state.dart';
import 'package:arafat/helper/globle.dart';
import 'dart:convert' as convert;

import 'package:http/http.dart' as http;

void masin() async {
  var headers = {
    'Authorization': 'Bearer BrsC3WwY3WXAuftUTIxBSnF13IPNjH',
    'Cookie': 'session_id=5f7e665c0632e79f13b4eebaf4ffc4ddc6ff5996'
  };
  var request = http.Request('GET', Uri.parse('http://161.97.141.100/api/custom/get_cat'));

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {
    print(await response.stream.bytesToString());
  }
  else {
    print(response.reasonPhrase);
  }
}
class UserCubit extends Cubit<UserState> {
  UserCubit(UserState initialState) : super(UserInitialState());

  get oauth2 => null;

  static UserCubit get(context) =>
      BlocProvider.of<UserCubit>(context, listen: false);

  late String userToken;
  late String userEmail;
////================ --- data =========================/////

  userData() async {


// The OAuth2 specification expects a client's identifier and secret
// to be sent when using the client credentials grant.
//
// Because the client credentials grant is not inherently associated with a user,
// it is up to the server in question whether the returned token allows limited
// API access.
//
// Either way, you must provide both a client identifier and a client secret:


masin();

/*DioHelpers.getData(url: "get_cat",).then((value) {
  print(value);
});*/

masin();
  }


  ///===========================--------------- Login Function   ---------------===============================
  userLogin(context, {required email, required password}) {
    Map XX = {};
    emit(LoginSuccess());

    emit(UserLoading());
    DioHelpers.postData(url: "authenticate", data: {
      "jsonrpc": "2.0",
      "params": {"login": "$email", "password": "$password", "db": "taknia"}
    }).then((value) {
      if (value.data.containsKey("result")) {
        debugPrint("aaaaaaaaaaaaa");
        currentUser = UserModel.fromJson(value.data);
        setCurrentUser(value.data);
        AppNavigator.navigateTo(context, HomeScreen());
        emit(LoginFailed());
      } else {
        showCustomToaster("user name or password are wrong");
        emit(LoginFailed());
      }
    }).catchError((e) {
      debugPrint(e.toString());
      showCustomToaster("try anther time");

      emit(LoginFailed());
    });
  }
}

 */



