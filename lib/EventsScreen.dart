import 'package:flutter/material.dart';

import 'components/MessageTile.dart';
import 'ThemeColors.dart';
import 'EventScreen.dart';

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
        Container(
          color: Colors.blueGrey[200],
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("UPCOMING", style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold
                ),),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("GOING", style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.white
                )),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("MAYBE", style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.white
                )),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("NO", style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.white
                )),
              )
            ],
          ),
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
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => EventScreen()));
      },
      child: Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(right: 10.0),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 5.0, bottom: 10.0),
                        child: Text("Today", style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w600,
                        ),),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text("3:00 pm", style: TextStyle(fontWeight: FontWeight.bold),),
                      ),
                      Text("8/5")
                    ],
                  ),
                ),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6.0),
                      child: Text("Play Time - Monday afternoons", style: TextStyle(
                          fontSize: 17.0
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(child: Text("Paula Pound (org)")),
                          Text("723 S Vine St")
                        ],
                      ),
                    ),
                    Text("Kids 0-5 (6 of 8), Moms (5), Kids All (8)", textAlign: TextAlign.left,),
                    Row(
                      children: <Widget>[
                        Expanded(child: Text("Recurring")),
                        Row(
                          children: <Widget>[
                            Text("RSVP:"),
                            DropdownButtonHideUnderline(child: DropdownButton<String>(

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
                            ),)

                          ],
                        )
                      ],
                    )
                  ],
                ))
              ],
            ),
            Divider(height: 6,)
          ],
        ),
      ),
    );
  }
}