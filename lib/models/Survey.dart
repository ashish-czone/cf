import 'package:flutter/material.dart';
import 'dart:convert';

class Choice {
  String answer;

  Choice({this.answer});

  Choice.fromJson(Map<String, dynamic> json)
      :answer = json['answer']
  ;

  Map<String, dynamic> toJson() =>
      {
        'answer': answer
      };
}

class Attempt{
  String userId;
  String answer;
  DateTime createdAt;
  Attempt({this.userId, this.answer, this.createdAt});
}

class Survey {

  String id;
  String question;
  String questionType;
  List<Choice> choices = List();
  Attempt attempt;

  Survey({this.id, this.attempt,this.question, this.questionType, this.choices});

  Survey.fromJson(Map<String, dynamic> json)
      :question = json['question'],
        id = json["_id"],
        questionType = json['questionType'],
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
        "questionType": questionType,
      };
}