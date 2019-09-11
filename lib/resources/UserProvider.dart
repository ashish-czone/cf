import 'package:http/http.dart' as http;
import 'package:cf/models/User.dart';
import 'dart:io';
import 'dart:convert';
import 'package:cf/bloc/AuthBloc.dart';
import 'ApiProvider.dart';

class UserProvider{

  static updateProfile(User user) async{
    Map response = await ApiProvider.post("user", user.toJson());

    print(response);
  }

  static Future<Map<String, dynamic>> getUserSuggestions(String term) async{
    Map response = await ApiProvider.get("user/suggestions/$term");
    return response;
  }
}