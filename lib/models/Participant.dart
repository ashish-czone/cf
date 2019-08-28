import 'package:flutter/material.dart';
import 'dart:convert';

class Participant {

  String name;
  String rsvp;

  Participant({this.name, this.rsvp});

  Participant.fromJson(Map<String, dynamic> json)
      :name = json['name'],
        rsvp = json['rsvp']
  ;

  static Participant fromJsonResult(Map<String, dynamic> json) {
    return Participant.fromJson(json);
  }


  Map<String, dynamic> toJson() =>
      {
        "name": name,
        "rsvp": rsvp
      };
}