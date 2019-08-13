import 'package:flutter/material.dart';
import 'components/MessageTile.dart';

class NewEventScreen extends StatefulWidget {
  NewEventScreen({Key key}) : super(key: key);

  @override
  _NewEventScreenState createState() => _NewEventScreenState();
}

class _NewEventScreenState extends State<NewEventScreen> {

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      appBar: AppBar(
        title: Text("Setup a New Event"),
      ),
    );
  }
}