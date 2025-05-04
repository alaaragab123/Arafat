import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ServicesHandler {
  Future<dynamic> getService(
      {String? urlSuffix, Map<String, String>? headers}) async {
    var headers = {
       // 'Authorization': 'Bearer oyHwASjY3nfpWjpkWVcdF1ARZN3I0t',
      'Authorization': 'Bearer 0XQaQN02Kci1Vr580j97LwGqLMu9kp',

      // 'Cookie': 'session_id=5f66951b0e3326282569672327d6f7879c8587a7'
    };
    print("////////////////urlSufffix/////////////////////////");
 //  print('http://185.194.217.86/api/custom/${urlSuffix.toString()}');
    // arafat.ddns.net:8069
    //token=V7PaXK8UgvjxD2twUzpoNMaFuHXGFh
    // var request = http.Request('GET', Uri.parse('http://185.194.217.86/api/custom/${urlSuffix.toString()}'));
    var request = http.Request(
        'GET',
        Uri.parse(
            'http://184.174.36.194:8069/api/custom/${urlSuffix.toString()}'));
               print(request.toString());


    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var responsee = await http.Response.fromStream(response);
    if (responsee.statusCode == 200) {
      return json.decode(responsee.body);
    } else {
      print(response.reasonPhrase);
    }
  }Future<dynamic>postService(
      {String? urlSuffix, Map<String, String>? headers}) async {
    var headers = {
       // 'Authorization': 'Bearer oyHwASjY3nfpWjpkWVcdF1ARZN3I0t',
      'Authorization': 'Bearer 0XQaQN02Kci1Vr580j97LwGqLMu9kp',

      // 'Cookie': 'session_id=5f66951b0e3326282569672327d6f7879c8587a7'
    };
    print("////////////////urlSufffix/////////////////////////");
 //  print('http://185.194.217.86/api/custom/${urlSuffix.toString()}');
    // arafat.ddns.net:8069
    //token=V7PaXK8UgvjxD2twUzpoNMaFuHXGFh
    // var request = http.Request('GET', Uri.parse('http://185.194.217.86/api/custom/${urlSuffix.toString()}'));
    var request = http.Request(
        'POST',
        Uri.parse(
            'http://184.174.36.194:8069/api/custom/${urlSuffix.toString()}'));
               print(request.toString());


    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var responsee = await http.Response.fromStream(response);
    if (responsee.statusCode == 200) {
      return json.decode(responsee.body);
    } else {
      print(response.reasonPhrase);
    }
  }
}
