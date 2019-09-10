import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:date_format/date_format.dart';
import 'package:cf/models/User.dart';
import 'package:http/http.dart' as http;
import 'package:cf/resources/ApiProvider.dart';
import 'package:cf/models/User.dart';
import 'package:cf/models/Event.dart';
import 'package:cf/models/Participant.dart';

enum FutureState{
  pending, error, success
}

class AuthBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  User user;

  AuthBloc(){
    initialize();
  }

  initialize() async{
    _streamController.sink.add(await getToken());
  }

  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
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


  Future<Map<String, dynamic>> login(String username, String password) async{
     var jsonData = {
       "username": username,
       "password" : password
     };
    final response = await ApiProvider.post("login", jsonData);
    if(response["user"] != null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: response['user']['_id']));
    }
    return response;
  }

  Future<Map<String, dynamic>> register(User user) async{

    final response = await ApiProvider.post("signup", user.toJson());
    if(response["user"] != null){
//      user = User.fromJson(response["user"]);
//      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
    }
    return response;
  }

  Future<Map<String, dynamic>> checkUserName(String username) async{
    var jsonData = {
      "username": username
    };
    final response = await ApiProvider.post("checkusername", jsonData);
    return response;
  }

  void dispose(){
    _streamController.close();
  }
}

class CustomerAccessToken{

  final String accessToken;
  final DateTime expiresAt;
  final String userId;

  CustomerAccessToken({@required this.accessToken, @required this.expiresAt, @required this.userId});

  CustomerAccessToken.fromJson(Map<String, dynamic> json)
      : accessToken = json['accessToken'],
        expiresAt = json['expiresAt'] != 'null'? DateTime.parse(json['expiresAt']): null,
      userId = json['userId'];

  Map<String, dynamic> toJson() => {
    'accessToken' : accessToken,
    'expiresAt' : expiresAt.toString(),
    'userId': userId
  };
}

final AuthBloc authBloc = AuthBloc();
