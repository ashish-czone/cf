import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:cf/models/User.dart';

class Participant {


  String rsvp;
  User user;

  Participant({this.user, this.rsvp});

  Participant.fromJson(Map<String, dynamic> json)
      :rsvp = json['rsvp'],
      user = (json['userId'] is String)?null:User.fromJson(json['userId'])
  ;

  static Participant fromJsonResult(Map<String, dynamic> json) {
    return Participant.fromJson(json);
  }


  Map<String, dynamic> toJson() =>
      {
        "rsvp": rsvp,
        "userId": user
      };
}