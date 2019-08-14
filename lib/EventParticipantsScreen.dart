import 'package:flutter/material.dart';

import 'ThemeColors.dart';
import 'components/MessageTile.dart';
import 'ProfileScreen.dart';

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
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 8.0
                  ),
                  child: Text('Wine and Cheese',style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0
                  ),),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text('Friday 7:00 pm 8/16', style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15.0
                  ),),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text('Abigale Adams (org)   1233 S. Gilpin St.', style: TextStyle(
                    fontWeight: FontWeight.bold
                  ),),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text('Adults All (14 of 16), Kids All (2)', style: TextStyle(
                      fontWeight: FontWeight.bold
                  ),),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('RSVP: Going (Me, Trevor)', style: TextStyle(
                    fontWeight: FontWeight.bold
                  ),),
                ),

        Expanded(child: ListView.builder(itemBuilder: (context, index){
          return GestureDetector(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage("https://dummyimage.com/50/ffffff/000000"),
              ),
              title: Text('Horse'),
              trailing: Text('Going'),
            ),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
          },);
        }))

      ],
    );

  }
}