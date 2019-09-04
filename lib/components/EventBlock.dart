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
            child: Text(widget.event.name,style: TextStyle(
                fontSize: 24.0
            ),),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(DateFormat.yMEd().add_jms().format(widget.event.date), style: TextStyle(
                fontSize: 16.0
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
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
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
                  },
                items: <String>['Going', 'Maybe', 'No']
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
      ),
    );
  }
}