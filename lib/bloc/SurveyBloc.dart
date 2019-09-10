import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:date_format/date_format.dart';
import 'package:cf/models/User.dart';
import 'package:http/http.dart' as http;
import 'package:cf/resources/ApiProvider.dart';
import 'package:cf/models/Survey.dart';
import 'package:cf/models/Participant.dart';
import 'package:cf/bloc/AuthBloc.dart';

enum FutureState{
  pending, error, success
}

class SurveyBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  User user;



  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
  }


  Future<Map> addSurvey(Survey survey){

    return ApiProvider.post("survey", survey.toJson());

  }

  Future<Map> surveyFreeTextAnswer(String freeText, String id) async{
    var token = await authBloc.getToken();
    Map jsonData = await ApiProvider.post("surveyanswer",
        {
          "userId": token.userId,
          "surveyId": id,
          "freeText": freeText
        });
    return jsonData;
  }

  Future<Map> surveySingleAnswer(String singleSelection, String id) async{
    var token = await authBloc.getToken();
    Map jsonData = await ApiProvider.post("surveyanswer",
        {
          "userId": token.userId,
          "surveyId": id,
          "singleSelection": singleSelection
        });
    return jsonData;
  }

  Future<Map> surveyMultipleAnswer(List<String> multipleSelection, String id) async{
    var token = await authBloc.getToken();
    Map jsonData = await ApiProvider.post("surveyanswer",
        {
          "userId": token.userId,
          "surveyId": id,
          "multipleSelection": multipleSelection
        });
    return jsonData;
  }


  Future<DataList<Survey>> getSurveys() async{

    Map jsonData = await ApiProvider.get("survey");
    return DataList<Survey>.fromJson(jsonData, Survey.fromJsonResult);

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

final SurveyBloc surveyBloc = SurveyBloc();
