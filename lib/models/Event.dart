import 'package:flutter/material.dart';
import 'dart:convert';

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

  Map<String, dynamic> toJson() =>
      {
        "userType": enumToString(userType),
        "range": enumToString(range),
        "ages": ages
      };
}

class Event{

  String name;
  DateTime date;
  String organizer;
  String host;
  String location;
  bool isRecurring;
  String recurringEvery;

  List<PublicInviteCondition> publicInvitationConditions = List();
  List<Neighborhood> neighborhoods = List();

  Event({this.name, this.date, this.organizer, this.host, this.location, this.isRecurring, this.recurringEvery});

  Map<String, dynamic> toJson() =>
      {
       "name": name,
        "date": date,
        "organizer": organizer,
        "host": host,
        "location": location,
        "isRecurring": isRecurring,
        "recurringEvery": recurringEvery,
        "publicInvitationConditions": publicInvitationConditions.map((PublicInviteCondition condition){
          return condition.toJson();
        }).toList(),
        "neighorhoods": neighborhoods.map((neighborhood){
          return enumToString(neighborhood);
        }).toList()
      };
}