import 'package:flutter/material.dart';

import 'components/MessageTile.dart';

class EventMessagesScreen extends StatefulWidget {
  EventMessagesScreen({Key key}) : super(key: key);

  @override
  _EventMessagesScreenState createState() => _EventMessagesScreenState();
}

class _EventMessagesScreenState extends State<EventMessagesScreen> {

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