import 'package:flutter/material.dart';
import 'dart:convert';

class Choice {
  String text;


  Choice({this.text});

  Choice.fromJson(Map<String, dynamic> json)
      :text = json['text']
  ;

  Map<String, dynamic> toJson() =>
      {
        'text': text
      };
}

class Attempt{
  String userId;
  String answer;
  List<String> multipleAnswers;
  DateTime createdAt;

  Attempt({this.userId, this.answer, this.createdAt});

  Attempt.fromJson(Map<String, dynamic> json)
  :answer = json['answer'],
  multipleAnswers = json['multipleAnswers'] as List,
  userId  = json['userId']
  ;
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
        choices = (json['text'] as List).map((value){
          return Choice.fromJson(value);
        }).toList()
//        attempt = Attempt.fromJson(json['attempt'])
  ;

  static Survey fromJsonResult(Map<String, dynamic> json) {
    return Survey.fromJson(json);
  }


  Map<String, dynamic> toJson() =>
      {
        'text': choices.map((Choice value){
          return value.toJson();
        }).toList(),
        "question": question,
        "questionType": questionType,
      };
}