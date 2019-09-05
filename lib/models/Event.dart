import 'package:flutter/material.dart';
import 'dart:convert';
import 'Participant.dart';

enum UserType{
  Everyone,
  Adults,
  Kids,
  Men,
  Women,
  Moms,
  Dads,
  Couples,
  Singles
}

String enumToString<T>(T d) {
  return '$d'.split('.').last;
}

T enumFromString<T>(List<T> values, String s) {
  return values.firstWhere((v) => enumToString<T>(v) == s);
}

enum Range{
  Between,
  Over,
  Under
}

enum Neighborhood{
    WashParkEast,
    WashParkWest,
    PlattPark,
    BonnieBrae,
    CorryMerill,
    DCC
}

class PublicInviteCondition{

  UserType userType;
  Range range;
  List<String> ages = List();

  PublicInviteCondition({this.userType, this.range, this.ages});

  PublicInviteCondition.fromJson(Map<String, dynamic> json)
      :userType = enumFromString(UserType.values, json['userType']),
        range = enumFromString(Range.values, json['range']),
        ages = (json['ages'] as List).map((value){
          return value.toString();
        }).toList()
  ;

  Map<String, dynamic> toJson() =>
      {
        "userType": enumToString(userType),
        "range": enumToString(range),
        "ages": ages
      };
}

class Event{
  
  Participant participant;

  String id;
  String name;
  DateTime date;
  String organizer;
  String host;
  String location;
  bool isRecurring;
  String recurringEvery;

  List<PublicInviteCondition> publicInvitationConditions = List();
  List<Neighborhood> neighborhoods = List();


  Event({this.participant, this.name, this.date, this.organizer, this.host, this.location, this.isRecurring, this.recurringEvery});

  Event.fromJson(Map<String, dynamic> json)
      :id = json['_id'],
        name = json['name'],
        date = json['date'] == null? null : DateTime.parse(json['date']),
        organizer = json['organizer'],
        host = json['host'],
        location = json['location'],
        isRecurring = json['isRecurring'],
        recurringEvery = json['recurringEvery'],
        publicInvitationConditions = (json['publicInvitationConditions'] as List).map((value){
        return PublicInviteCondition.fromJson(value);
        }).toList(),
        neighborhoods = (json['neighborhoods'] as List).map((value){
          return enumFromString(Neighborhood.values, value);
        }).toList(),
        participant = json['participant'] != null ? Participant.fromJson(json['participant']) : null
  ;

  static Event fromJsonResult(Map<String, dynamic> json){
    return Event.fromJson(json);
  }

  Map<String, dynamic> toJson() =>
      {
       "name": name,
        "date": date != null ? date.toString() : null,
        "organizer": organizer,
        "host": host,
        "location": location,
        "isRecurring": isRecurring,
        "recurringEvery": recurringEvery,
        "publicInvitationConditions": publicInvitationConditions.map((PublicInviteCondition condition){
          return condition.toJson();
        }).toList(),
        "neighborhoods": neighborhoods.map((neighborhood){
          return enumToString(neighborhood);
        }).toList()
      };
}