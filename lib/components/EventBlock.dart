import 'package:flutter/material.dart';

class EventBlock extends StatefulWidget{

  @override
  _EventBlockState createState() => _EventBlockState();
}

class _EventBlockState extends State<EventBlock> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(
                bottom: 8.0
            ),
            child: Text('Wine and Cheese',style: TextStyle(
                fontSize: 24.0
            ),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text('Friday 7:00 pm 8/16', style: TextStyle(
                fontSize: 16.0
            ),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text('Abigale Adams (org)   1233 S. Gilpin St.', style: TextStyle(
            ),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: <Widget>[
                Text('Adults All (14 of 16)', style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),),
                Text(', Kids All (2)', style: TextStyle(fontStyle: FontStyle.italic),)
              ],
            ),
          ),
          Row(
            children: <Widget>[
              Text('RSVP: '),
              Text('Going (Me, Trevor)', style: TextStyle(
                  fontWeight: FontWeight.bold
              ))
            ],
          )
        ],
      ),
    );
  }
}