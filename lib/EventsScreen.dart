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
        child: Card(
          //shape: Theme.of(context).cardTheme.shape,
          elevation: 2.0,
          color: widget.bgcolor,
          child: Container(
            padding: EdgeInsets.all(15.0),
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 140,
                      padding: EdgeInsets.only(right: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(bottom: 10.0),
                            child: Text(DateFormat('EEEEE', 'en_US').format(widget.event.date),
                              style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w600,
                            ),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text(DateFormat('jm', 'en_US').format(widget.event.date), style: TextStyle(fontWeight: FontWeight.bold),),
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
                              Expanded(child: Text(widget.event.organizer)),
                              Padding(
                                padding: const EdgeInsets.only(right:8.0),
                                child: Text(widget.event.location),
                              )
                            ],
                          ),
                        ),
//                      Text("Kids 0-5 (6 of 8), Moms (5), Kids All (8)", textAlign: TextAlign.left,),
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
                        )
                      ],
                    ))
                  ],
                ),
              ],
            ),
          )),
    );
  }
}


