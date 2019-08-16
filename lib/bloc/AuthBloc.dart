import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:date_format/date_format.dart';
import 'package:cf/models/User.dart';

class AuthBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  User user;

  AuthBloc(){
    initialize();
  }

  initialize() async{
    //_streamController.sink.add(await getToken());
  }

  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  void setToken(CustomerAccessToken token) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("auth.token", jsonEncode(token));
    _streamController.sink.add(token);
  }

  Future<CustomerAccessToken> getToken() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = await prefs.getString("auth.token");
    if(token == null){
      return null;
    }
    Map<String, dynamic> json = jsonDecode(token);
    return CustomerAccessToken.fromJson(json);
  }

  void login(String username, String password) async{

    user = User(username: username);
    setToken(CustomerAccessToken(accessToken: 'token', expiresAt: null));
  }

  void dispose(){
    _streamController.close();
  }
}

class CustomerAccessToken{

  final String accessToken;
  final DateTime expiresAt;
  CustomerAccessToken({@required this.accessToken, @required this.expiresAt});

  CustomerAccessToken.fromJson(Map<String, dynamic> json)
      : accessToken = json['accessToken'],
        expiresAt = json['expiresAt'] != 'null'? DateTime.parse(json['expiresAt']): null;

  Map<String, dynamic> toJson() => {
    'accessToken' : accessToken,
    'expiresAt' : expiresAt.toString()
  };
}

final AuthBloc authBloc = AuthBloc();
