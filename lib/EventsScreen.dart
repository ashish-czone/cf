import 'package:flutter/material.dart';

import 'components/MessageTile.dart';

class EventsScreen extends StatefulWidget {
  EventsScreen({Key key}) : super(key: key);

  @override
  _EventsScreenState createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {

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
        Expanded(child: ListView.builder(
            itemCount: 5,
            itemBuilder: (BuildContext context, int index){
              return EventTile();
            })
        ),

      ],
    );
  }
}

class EventTile extends StatefulWidget{


  @override
  _EventTileState createState() => _EventTileState();
}

class _EventTileState extends State<EventTile> {

  String dropdownValue = 'One';


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      children: <Widget>[
        Column(
          children: <Widget>[
            Text("Today"),
            Text("3:00 pm"),
            Text("8/5")
          ],
        ),
        Column(
          children: <Widget>[
            Text("Play Time - Monday afternoons"),
            Row(
              children: <Widget>[
                Text("Paula Pound (org)"),
                Text("723 S Vine St")
              ],
            ),
            Text("Kids 0-5 (6 of 8), Moms (5), Kids All (8)"),
            Row(
              children: <Widget>[
                Text("Recurring"),
                Row(
                  children: <Widget>[
                    Text("RSVP:"),
                    DropdownButton<String>(
                      value: dropdownValue,
                      onChanged: (String newValue) {
                        setState(() {
                          dropdownValue = newValue;
                        });
                      },
                      items: <String>['One', 'Two', 'Free', 'Four']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      })
                          .toList(),
                    ),
                  ],
                )
              ],
            )
          ],
        )
      ],
    );
  }
}