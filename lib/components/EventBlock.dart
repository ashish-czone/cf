import 'package:flutter/material.dart';
import 'package:cf/models/Event.dart';
import 'package:intl/intl.dart';

class EventBlock extends StatefulWidget{
  final Event event;

  EventBlock({this.event, Key key}) : super(key: key);

  @override
  _EventBlockState createState() => _EventBlockState();
}

class _EventBlockState extends State<EventBlock> {
  String dropdownValue = 'Going';

  List<bool> isSelected = [true , false, false];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      margin: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: Colors.white70,
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
              color: Color(0x1a000000),
              offset: Offset(0.0, 10.0),
              blurRadius: 15.0,
              spreadRadius: -3.0
          ),
          BoxShadow(
              color: Color(0x0d000000),
              offset: Offset(0.0, 4.0),
              blurRadius: 6.0,
              spreadRadius: -2.0
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.only(bottom: 5.0),
                  child: Text(
                    widget.event.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,),
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.date_range,
                        size: 16.0,
                        color: Colors.black54,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Text(DateFormat('MMMM', 'en_US')
                          .format(widget.event.date)
                          .toUpperCase(),
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Text(DateFormat('d', 'en_US')
                          .format(widget.event.date)
                          .toUpperCase(),
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 5.0),
                        width: 1,
                        height: 10,
                        color: Colors.black26,
                      ),
                      Text(DateFormat('jm', 'en_US')
                          .format(widget.event.date)
                          .toUpperCase(),
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 5.0),
                        width: 1,
                        height: 10,
                        color: Colors.black26,
                      ),
                      Text(DateFormat('EEEEE', 'en_US')
                          .format(widget.event.date)
                          .toUpperCase(),
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),
                      )
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.location_on,
                        size: 16.0,
                        color: Colors.black54,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Text(widget.event.location,
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),
                      )
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.perm_identity,
                        size: 16.0,
                        color: Colors.black54,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Text(widget.event.organizer,
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),)
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.repeat,
                        size: 16.0,
                        color: Colors.black54,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Text('Recurring - 14 days',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14.0,),)
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Icon(
                        Icons.group,
                        size: 16.0,
                        color: Colors.black54,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.0),
                      ),
                      Expanded(
                        child: Text(
                          "Kids 0-5 (6 of 8), Moms ( 2 of 5), Kids >5 ( 0 of 8)",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14.0,),),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            child: ToggleButtons(
              renderBorder: false,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(5.0),
                  width: MediaQuery.of(context).size.width/3-8.0,
                  child: Column(
                    children: <Widget>[
                      Icon(Icons.event_available),
                      Text('Going')
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(5.0),
                  width: MediaQuery.of(context).size.width/3-8.0,
                  child: Column(
                    children: <Widget>[
                      Icon(Icons.event),
                      Text('Maybe')],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(5.0),
                  width: MediaQuery.of(context).size.width/3-8.0,
                  child: Column(
                    children: <Widget>[
                      Icon(Icons.event_busy),
                      Text('Not Going')
                    ],
                  ),
                ),
              ],
              onPressed: (int index) {
                setState(() {
                  for (int buttonIndex = 0;
                  buttonIndex < isSelected.length;
                  buttonIndex++) {
                    if (buttonIndex == index) {
                      isSelected[buttonIndex] = true;
                    } else {
                      isSelected[buttonIndex] = false;
                    }
                  }
                });
              },
              isSelected: isSelected,
            ),
          ),
        ],
      ),
    );
  }
}