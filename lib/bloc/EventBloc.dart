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
import 'package:cf/bloc/AuthBloc.dart';

enum FutureState{
  pending, error, success
}

class EventBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  User user;



  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
  }


  Future<Map> addEvent(Event event){

    return ApiProvider.post("events", event.toJson());

  }


  Future<DataList<Event>> getEvents() async{

    Map jsonData = await ApiProvider.get("events");
    return DataList<Event>.fromJson(jsonData, Event.fromJsonResult);

  }

  Future<DataList<Participant>> updateRSVP(String eventId, String rsvp) async{
    var token = await authBloc.getToken();
    Map jsonData = await ApiProvider.post("participants/rsvp",
    {
      "eventId": eventId,
      "userId": token.userId,
      "rsvp": rsvp
    });
    return DataList<Participant>.fromJson(jsonData, Participant.fromJsonResult);

  }

  Future<DataList<Participant>> getParticipants(String eventId) async{

    Map jsonData = await ApiProvider.get("participants/event?eventId="+eventId);
    return DataList<Participant>.fromJson(jsonData, Participant.fromJsonResult);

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

final EventBloc eventBloc = EventBloc();
