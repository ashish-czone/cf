import 'package:flutter/material.dart';

import 'ThemeColors.dart';
import 'components/MessageTile.dart';
import 'ProfileScreen.dart';
import 'components/EventBlock.dart';
import 'models/Event.dart';
import 'models/Participant.dart';
import 'package:cf/bloc/EventBloc.dart';
import 'resources/ApiProvider.dart';
import 'package:cf/models/User.dart';

class EventParticipantsScreen extends StatefulWidget {
  final Event event;

  EventParticipantsScreen({this.event, Key key}) : super(key: key);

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
        EventBlock(event: widget.event),

        Expanded(child: FutureBuilder<DataList<Participant>>(
            future: eventBloc.getParticipants(widget.event.id),
            builder: (BuildContext context,
                AsyncSnapshot<DataList<Participant>> snapshot) {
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
                      return ListView.builder(
                          itemCount: snapshot.data.data.length,
                          itemBuilder: (BuildContext context, int index) {
                            return ParticipantTile(
                              participant: snapshot.data.data[index],
                            );
                          });
                    }else{
                      return Text("No Participants found!");
                    }
                  }
              }
              return Container();
            })),

      ],
    );

  }
}


class ParticipantTile extends StatefulWidget {

  final Participant participant;

  ParticipantTile({this.participant});

  @override
  _ParticipantTileState createState() => _ParticipantTileState();
}

class _ParticipantTileState extends State<ParticipantTile> {
  String dropdownValue = 'Going';

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      child: Padding(
        padding: const EdgeInsets.only(right: 28.0),
        child: ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage("https://dummyimage.com/50/ffffff/000000"),
          ),
          title: Text(widget.participant.user.username),
          trailing: Text(widget.participant.rsvp),
        ),
      ),
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(participant: widget.participant)));
        },);
  }
}