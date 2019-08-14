import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget{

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
                Expanded(child: Text("Anna"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Last Name:")),
                Expanded(child: Text("Abrams"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Address:")),
                Expanded(child: Text("577 S.High St"))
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
                Expanded(child: Text("11/12/1980"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Gender:")),
                Expanded(child: Text("Female"))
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
                Expanded(child: Text("Albert Abrams"))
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
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("Albert Abrams:")),
                Expanded(child: Text("1/1/2010")),
                Expanded(child: Text("9yrs")),
                Expanded(child: Text("Boy")),

              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left:10.0),
            child: Row(
              children: <Widget>[
                Expanded(child: Text("AmberAbrams:")),
                Expanded(child: Text("1/1/2012")),
                Expanded(child: Text("7yrs")),
                Expanded(child: Text("Girl")),

              ],
            ),
          ),

        ],
      ),
    );
  }
}