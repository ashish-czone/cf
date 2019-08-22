import 'package:http/http.dart' as http;
import 'package:cf/models/User.dart';
import 'dart:io';
import 'dart:convert';
import 'package:cf/bloc/AuthBloc.dart';
import 'ApiProvider.dart';

class UserProvider{

  static updateProfile(User user) async{
    String string = user.toJson().toString();
    http.Response response = await ApiProvider.post("user", string);
    var decoded = json.decode(response.body);
    print(decoded);
  }
}