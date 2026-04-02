import 'dart:convert';

import 'package:bloc_learn_app/model/login_req_model.dart';
import 'package:bloc_learn_app/model/login_resp_model.dart';
import 'package:http/http.dart' as http;

class LoginRepo {
  Future<LoginRespModel> login(String userName, String password) async {
    var url = 'https://dummyJson.com/auth/login';

    LoginRequestModel loginRequestModel = LoginRequestModel(
      username: userName,
      password: password,
    );

    http.Response response = await http.post(
      Uri.parse(url),
      headers: {'Content-type': 'application/json'},
      body: jsonEncode(loginRequestModel.toJson()),
    );

    try {
      if (response.statusCode == 200) {
        var resp = response.body;
        var respBody = jsonDecode(resp);
        return LoginRespModel.fromJson(respBody);
      } else {
        throw Exception('Invalid Credentials');
      }
    } catch (e) {
      throw Exception();
    }
  }
}
