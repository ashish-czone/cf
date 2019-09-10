import 'package:flutter/material.dart';
class Child{
  String firstname;
  String lastname;
  String age;
  String gender;
  DateTime dob;

  Child({this.firstname, this.lastname, this.age, this.dob, this.gender});

  Child.fromJson(Map<String, dynamic> json)
  :firstname = json['firstname'],
  lastname = json['lastname'],
  gender = json['gender'],
  dob = json['dob'] !=null ?DateTime.parse(json['dob']):null,
  age = json['age']
  ;

  Map<String, dynamic> toJson() =>
      {
        'firstname' : firstname,
        'lastname': lastname,
        'gender': gender,
        'dob': dob != null ? dob.toString() : null,
        'age': age
      };
}

class User {
  String id;
  String username;
  String firstname;
  String lastname;
  String spouseFirstName;
  String spouseLastName;
  String spouseGender;
  DateTime spouseDob;
  String phone;
  String password;
  String email;
  String address;
  String state;
  String city;
  String zip;
  String neighborhood;
  String approximateAddress;
  String gender;
  DateTime dob;
  String url;
  List<Child> children = List();


  User({this.children, this.firstname,this.spouseDob, this.spouseFirstName, this.spouseGender, this.spouseLastName,
    this.lastname, this.username, this.email, this.approximateAddress, this.state, this.city, this.zip,
    this.neighborhood, this.gender, this.dob, this.url});

  User.fromJson(Map<String, dynamic> json)
      : id = json['_id'],
        firstname = json['firstname'],
        username = json['username'],
        lastname = json['lastname'],
        children = (json['children'] as List).map((value){
          return Child.fromJson(value);
        }).toList(),
        spouseFirstName = json['spouseFirstName'],
        spouseLastName = json['spouseLastName'],
        spouseGender = json['spouseGender'],
        spouseDob = json['spouseDob'] != null ? DateTime.parse(json['spouseDob']): null,
        email = json['email'],
        phone = json['phone'],
        password = json['password'],
        address = json['address'],
        state = json['state'],
        city = json['city'],
        zip = json['zip'],
        neighborhood = json['neighborhood'],
        approximateAddress = json['approximateAddress'],
        gender = json['gender'],
        dob = json['dob'] != null ? DateTime.parse(json['dob']):null,
        url = json['url'];

  Map<String, dynamic> toJson() =>
      {
        'children': children.map((Child value){
          return value.toJson();
        }).toList(),
        'spouseFirstName': spouseFirstName,
        'spouseLastName': spouseLastName,
        'spouseGender': spouseGender,
        'spouseDob': spouseDob != null ? spouseDob.toString() : null,
        'username': username,
        'firstname': firstname,
        'lastname': lastname,
        'email': email,
        'phone' : phone,
        'password': password,
        'address': address,
        'state': state,
        'city': city,
        'zip': zip,
        'neighborhood': neighborhood,
        'approximateAddress': approximateAddress,
        'gender': gender,
        'dob': dob != null ? dob.toString() : null,
        'url': url,
      };
}
