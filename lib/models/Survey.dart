import 'package:flutter/material.dart';
import 'dart:convert';

class Choice {
  String name;

  Choice({this.name});

  Choice.fromJson(Map<String, dynamic> json)
      :name = json['name']
  ;

  Map<String, dynamic> toJson() =>
      {
        'name': name
      };
}

class Survey {

  String question;
  String answer;
  List<Choice> choices = List();

  Survey({this.question, this.answer, this.choices});

  Survey.fromJson(Map<String, dynamic> json)
      :question = json['question'],
        answer = json['answer'],
        choices = (json['children'] as List).map((value){
          return Choice.fromJson(value);
        }).toList()
  ;

  static Survey fromJsonResult(Map<String, dynamic> json) {
    return Survey.fromJson(json);
  }


  Map<String, dynamic> toJson() =>
      {
        'children': choices.map((Choice value){
          return value.toJson();
        }).toList(),
        "question": question,
        "answer": answer,
      };
}