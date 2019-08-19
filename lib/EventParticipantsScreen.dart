import 'package:flutter/material.dart';

import 'ThemeColors.dart';
import 'components/MessageTile.dart';
import 'ProfileScreen.dart';
import 'components/EventBlock.dart';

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                EventBlock(),

        Expanded(child: ListView.builder(itemBuilder: (context, index){
          return GestureDetector(
            child: Padding(
              padding: const EdgeInsets.only(right: 28.0),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage("https://dummyimage.com/50/ffffff/000000"),
                ),
                title: Text('Horse'),
                trailing: Text('Going'),
              ),
            ),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
          },);
        }))

      ],
    );

  }
}