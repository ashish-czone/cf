import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'components/MessageTile.dart';
import 'ThemeColors.dart';
import 'EventScreen.dart';
import 'package:cf/bloc/EventBloc.dart';
import 'resources/ApiProvider.dart';
import 'models/Event.dart';
import 'package:cf/models/User.dart';
import 'package:cf/models/Participant.dart';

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
                child: Text(
                  "UPCOMING",
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("GOING",
                    style: TextStyle(fontSize: 16.0, color: Colors.white)),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("MAYBE",
                    style: TextStyle(fontSize: 16.0, color: Colors.white)),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("NO",
                    style: TextStyle(fontSize: 16.0, color: Colors.white)),
              )
            ],
          ),
        ),
        Expanded(child: FutureBuilder<DataList<Event>>(
            future: eventBloc.getEvents(),
            builder: (BuildContext context,
                AsyncSnapshot<DataList<Event>> snapshot) {
              switch (snapshot.connectionState) {
                case ConnectionState.none:
                  return new Text('Input a URL to start');
                case ConnectionState.waiting:
                  return new Center(child: new CircularProgressIndicator());
                case ConnectionState.active:
                  return new Text('');
                case ConnectionState.done:
                  if (snapshot.hasError) {
                    return new Text(
                      '${snapshot.error}',
                      style: TextStyle(color: Colors.red),
                    );
                  } else {
                    if(snapshot.hasData){
                      if(snapshot.data.data.length > 0){
                        return ListView.builder(
                            itemCount: snapshot.data.data.length,
                            itemBuilder: (BuildContext context, int index) {

                                return EventTile(
                                  event: snapshot.data.data[index],
                                  bgcolor: (index % 2) == 0 ? Colors.blueGrey[50] : Colors.white,
                                );
                            });
                      } else {
                        return Text("No Events found!", style: TextStyle(fontSize: 18.0, color: Colors.blue),);
                      }
                    }
                  }
              }
              return Container();
            })),
      ],
    );
  }
}

class EventTile extends StatefulWidget {

  final Event event;
  final Color bgcolor;
  EventTile({this.event, this.bgcolor});

  @override
  _EventTileState createState() => _EventTileState();
}

class _EventTileState extends State<EventTile> {

  String dropdownValue;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dropdownValue = widget.event.participant != null?widget.event.participant.rsvp:"select";
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
        onTap: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => EventScreen(event: widget.event,))
          );
        },
        child: Container(
          color: Colors.black12,
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 100.0,
                    height: 120.0,
                    color: Colors.blueGrey,
                    padding: EdgeInsets.all(5.0),
                    child: Column(
                      children: <Widget>[
                        Text(DateFormat('MMMM', 'en_US').format(widget.event.date).toUpperCase(),
                          style: TextStyle(fontSize: 14.0, letterSpacing: 1.5, color: Colors.white),),
                        Expanded(
                          child: Center(
                            child: Text(DateFormat('d', 'en_US').format(widget.event.date),
                              style: TextStyle(fontSize: 40.0, color: Colors.white),),
                          ),
                        ),
                        Text(DateFormat('EEEEE', 'en_US').format(widget.event.date),
                          style: TextStyle(color: Colors.white, fontSize: 12.0),),
                        Padding(padding: EdgeInsets.symmetric(vertical: 2.0),),
                        Text(DateFormat('jm', 'en_US').format(widget.event.date),
                          style: TextStyle(color: Colors.white, fontSize: 12.0),),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 10.0, right: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            padding: EdgeInsets.only(bottom: 5.0),
                            child: Text("Women in Tech-Sebu Meetup",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                          Container(
                            child: Row(
                              children: <Widget>[
                                Icon(Icons.location_on, size: 16.0,),
                                Text(widget.event.location)
                              ],
                            ),
                          ),
                          Container(
                            child: Row(
                              children: <Widget>[
                                Icon(Icons.perm_identity, size: 16.0,),
                                Text(widget.event.organizer)
                              ],
                            ),
                          ),
                          Container(
                            child: Row(
                              children: <Widget>[
                                Icon(Icons.repeat, size: 16.0,),
                                Text('Recurring - 14 days')
                              ],
                            ),
                          ),
                          Container(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.group, size: 16.0,),
                                Expanded(
                                  child: Text("Kids 0-5 (6 of 8), Moms (5), Kids All (8)"),
                                )
                              ],
                            ),
                          ),
                          Row(
                            children: widget.event.publicInvitationConditions.map((PublicInviteCondition v){
                              var age = "";
                              if(v.range ==  Range.Between) {
                                age = '${v.ages[0]} - ${v.ages[1]}';
                              }else if(v.range == Range.Over){
                                age = "Over ${v.ages[0]}";
                              }else if(v.range == Range.Under){
                                age = "Under ${v.ages[0]}";
                              }
                              return Text('${enumToString(v.userType)} ($age)'
                                , textAlign: TextAlign.left,);
                            }).toList(),
                          ),
                          Row(
                            children: <Widget>[
                              Text("RSVP:"),
                              DropdownButtonHideUnderline(child: DropdownButton<String>(
                                value: dropdownValue,
                                onChanged: (String newValue) {
                                  setState(() {
                                    dropdownValue = newValue;
                                  });
                                  eventBloc.updateRSVP(widget.event.id, dropdownValue);
                                },
                                items: <String>['select','Going', 'Maybe', 'No']
                                    .map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),

                              ),)

                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                //button group for rsvp
              ),
            ],
          ),
        ),
    );
  }
}


