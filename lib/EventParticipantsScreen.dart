import 'package:flutter/material.dart';

import 'components/MessageTile.dart';

class EventParticipantsScreen extends StatefulWidget {
  EventParticipantsScreen({Key key}) : super(key: key);

  @override
  _EventParticipantsScreenState createState() => _EventParticipantsScreenState();
}

class _EventParticipantsScreenState extends State<EventParticipantsScreen> {

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Text("MESSAGES"),
            Text("EVENT DETAILS"),
            Text("PARTICIPANTS"),
          ],
        ),
        ListView.builder(
            itemCount: 5,
            itemBuilder: (BuildContext context, int index){
              return MessageTile();
            }),
        Text("ALL MESSAGES", style: TextStyle(
            fontSize: 22.0
        ),),
        ListView.builder(
            itemCount: 5,
            itemBuilder: (BuildContext context, int index){
              return MessageTile();
            })
      ],
    );
  }
}