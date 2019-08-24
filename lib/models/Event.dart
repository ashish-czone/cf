import 'package:flutter/material.dart';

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

enum Range{
  Between,
  Over,
  Under
}

enum Neighborhood{
    WashParkEast
}

class PublicInviteCondition{

  UserType userType;
  Range range;
  List<int> ages = List();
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
}