import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'models/Participant.dart';
import 'package:cf/models/User.dart';

class ProfileScreen extends StatefulWidget{
  final Participant participant;
  ProfileScreen({this.participant});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(
                top: 10.0,
                bottom: 30.0
            ),
            child: Text('My Profile',style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25.0,
            ),
            textAlign: TextAlign.center,),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("First Name:")),
                Expanded(child: Text(widget.participant.user.username))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Last Name:")),
                Expanded(child: Text(widget.participant.user.lastname))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Address:")),
                Expanded(child: Text(widget.participant.user.address))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Neighborhood:")),
                Expanded(child: Text("WestParkEast"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Birthdate:")),
                Expanded(child: Text(DateFormat.yMd('en_US').format(widget.participant.user.dob)))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Gender:")),
                Expanded(child: Text(widget.participant.user.gender))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Single:")),
                Expanded(child: Text("No"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 50.0, left: 10.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Spouse/partner:")),
                Expanded(child: Text(widget.participant.user.spouseFirstName+' '+widget.participant.user.spouseLastName))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top:20.0, left: 10.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Children:")),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(bottom: 8.0, top: 8.0),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text("Name",
                          style: TextStyle(fontSize: 15.0),),
                        flex: 1,
                      ),
                      Expanded(
                        child: Text("Gender",
                          style: TextStyle(fontSize: 15.0),),
                        flex: 1,
                      ),
                      Expanded(
                        child: Text("Age",
                          style: TextStyle(fontSize: 15.0),),
                        flex: 1,
                      ),
                      Expanded(
                        child: Text("DOB",
                          style: TextStyle(fontSize: 15.0),),
                        flex: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: widget.participant.user.children.map((Child child){
                return Row(
                  children: <Widget>[
                    Expanded( child: Text(child.firstname+" "+child.lastname,
                      style: TextStyle(fontSize: 15.0),
                    ), flex: 1,),
                    Expanded( child:Text(child.gender,
                      style: TextStyle(fontSize: 15.0),
                    ), flex: 1,),
                    Expanded( child:Text(child.age,
                      style: TextStyle(fontSize: 15.0),
                    ), flex: 1,),
                    Expanded( child:Text(DateFormat.yMd('en_US').format(child.dob),
                      style: TextStyle(fontSize: 15.0),
                    ), flex: 1,),
                  ],
                );
              }).toList(),
            ),
          ),

        ],
      ),
    );
  }
}