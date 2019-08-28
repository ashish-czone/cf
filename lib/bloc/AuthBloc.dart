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
       "email": username,
       "password" : password
     };
    final response = await ApiProvider.post("login", jsonData);
    if(response["user"] == null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null));
    }
    return response;
  }

  Future<Map<String, dynamic>> register(User user) async{

    final response = await ApiProvider.post("signup", user.toJson());
    if(response["user"] != null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null));

    }
    return response;
  }

  Future<Map> addEvent(Event event){

    return ApiProvider.post("events", event.toJson());

  }

  Future<DataList<Event>> getEvents(){

    return ApiProvider.get("events");

  }

  Future<DataList<Participant>> getParticipants(String eventId){

    return ApiProvider.getParticipant("participants/event?eventId="+eventId);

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
